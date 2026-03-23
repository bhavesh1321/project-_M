// lib/repositories/joystick_repository.dart
// ─────────────────────────────────────────────────────────────
// Single source of truth for all joystick CRUD operations.
//
// READ strategy:
//   Primary   → Firestore realtime stream (ordered by lastUsedAt desc)
//   Fallback  → Hive local cache (used when Firestore is offline)
//
// WRITE strategy:
//   1. Write to Firestore
//   2. Mirror to Hive for offline availability
//
// BUG FIX — handleError() return value is silently discarded:
//   Stream.handleError(callback) catches errors but DOES NOT emit
//   a new event to the stream — the return value of the callback
//   is ignored.  To turn an error into a data event we must use
//   StreamTransformer.fromHandlers(handleError: ...) which gives
//   us direct access to the sink and lets us call sink.add(value).
// ─────────────────────────────────────────────────────────────

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import 'package:virtual_joystick/core/constants/app_constants.dart';
import 'package:virtual_joystick/core/providers/auth_provider.dart';
import 'package:virtual_joystick/models/joystick_config.dart';

part 'joystick_repository.g.dart';

// ── Provider ─────────────────────────────────────────────────
@riverpod
JoystickRepository joystickRepository(Ref ref) {
  final uid = ref.watch(currentUserProvider)?.uid;
  return JoystickRepository(uid: uid);
}

// ── Repository ────────────────────────────────────────────────
class JoystickRepository {
  JoystickRepository({required this.uid});

  final String? uid;
  final _uuid = const Uuid();
  final _db = FirebaseFirestore.instance;

  // ── Firestore reference ───────────────────────────────────────
  CollectionReference<Map<String, dynamic>> get _col {
    assert(uid != null, 'User must be signed in to access joysticks');
    return _db
        .collection(AppConstants.colUsers)
        .doc(uid)
        .collection(AppConstants.colJoysticks);
  }

  // ── Hive box ─────────────────────────────────────────────────
  Box<dynamic> get _box => Hive.box<dynamic>(AppConstants.boxJoysticks);

  // ── STREAM all joysticks, ordered by lastUsedAt desc ─────────
  Stream<List<JoystickConfig>> watchAll() {
    if (uid == null) return const Stream.empty();

    final firestoreStream =
        _col.orderBy('createdAt', descending: true).snapshots().map((snap) {
      final configs = snap.docs
          .map((doc) => JoystickConfig.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
      _mirrorToHive(configs); // keep local cache in sync
      return configs;
    });

    // BUG FIX: use StreamTransformer instead of handleError().
    //
    // Stream.handleError(fn) → fn's return value is IGNORED.
    //   The stream emits NO data after the error is caught.
    //
    // StreamTransformer.fromHandlers(handleError: (e, st, sink) { ... })
    //   → sink.add(value) correctly emits a data event to the stream.
    //   This is the only correct way to convert a stream error into data.
    return firestoreStream.transform(
      StreamTransformer<List<JoystickConfig>,
          List<JoystickConfig>>.fromHandlers(
        handleError: (error, stackTrace, sink) {
          // Firestore offline → serve stale data from Hive cache.
          // The UI stays populated instead of showing an empty screen.
          sink.add(_readFromHive());
        },
      ),
    );
  }

  // ── READ ONCE by ID ───────────────────────────────────────────
  Future<JoystickConfig?> getById(String id) async {
    try {
      final doc = await _col.doc(id).get();
      if (!doc.exists || doc.data() == null) return null;
      return JoystickConfig.fromJson({...doc.data()!, 'id': doc.id});
    } catch (_) {
      final raw = _box.get('joystick_$id');
      if (raw == null) return null;
      try {
        return JoystickConfig.fromJson(Map<String, dynamic>.from(raw as Map));
      } catch (_) {
        return null;
      }
    }
  }

  // ── CREATE ────────────────────────────────────────────────────
  Future<JoystickConfig> create({
    required String name,
    required String protocol,
    required String boardType,
    required List<String> features,
  }) async {
    final id = _uuid.v4();
    final now = DateTime.now();
    final config = JoystickConfig(
      id: id,
      name: name,
      protocol: protocol,
      boardType: boardType,
      features: features,
      layout: const [],
      createdAt: now,
      lastUsed: now,
    );

    await _col.doc(id).set(config.toJson());
    _box.put('joystick_$id', config.toJson());
    return config;
  }

  // ── UPDATE (upsert — also used by undo-delete) ────────────────
  Future<void> update(JoystickConfig config) async {
    if (uid == null) throw Exception('Not authenticated');
    final updated = config.copyWith(lastUsed: DateTime.now());
    // set() with SetOptions(merge: true) acts as upsert —
    // works for both update and undo-restore.
    await _col.doc(config.id).set(updated.toJson(), SetOptions(merge: true));
    _box.put('joystick_${config.id}', updated.toJson());
  }

  // ── TOUCH lastUsedAt (called when user opens operator) ────────
  Future<void> touchLastUsed(String id) async {
    if (uid == null) return;
    final now = DateTime.now();
    await _col.doc(id).update({'lastUsed': now.toIso8601String()});
    // Update the cached copy too
    final raw = _box.get('joystick_$id');
    if (raw != null) {
      final map = Map<String, dynamic>.from(raw as Map)
        ..['lastUsed'] = now.toIso8601String();
      _box.put('joystick_$id', map);
    }
  }

  // ── DELETE ────────────────────────────────────────────────────
  Future<void> delete(String id) async {
    if (uid == null) throw Exception('Not authenticated');
    await _col.doc(id).delete();
    await _box.delete('joystick_$id');
  }

  // ── HIVE helpers ─────────────────────────────────────────────
  void _mirrorToHive(List<JoystickConfig> configs) {
    for (final c in configs) {
      _box.put('joystick_${c.id}', c.toJson());
    }
  }

  List<JoystickConfig> _readFromHive() {
    return _box.keys
        .where((k) => (k as String).startsWith('joystick_'))
        .map((k) {
          final raw = _box.get(k);
          if (raw == null) return null;
          try {
            return JoystickConfig.fromJson(
              Map<String, dynamic>.from(raw as Map),
            );
          } catch (_) {
            return null;
          }
        })
        .whereType<JoystickConfig>()
        .toList()
      ..sort(
        (a, b) => (b.lastUsed ?? DateTime(0)).compareTo(
          a.lastUsed ?? DateTime(0),
        ),
      );
  }
}
