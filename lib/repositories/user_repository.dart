// lib/repositories/user_repository.dart
// ─────────────────────────────────────────────────────────────
// Handles reads and updates to the users/{uid} Firestore doc.
// Primarily used by the Profile sheet and free/pro tier checks.
// ─────────────────────────────────────────────────────────────

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:virtual_joystick/core/constants/app_constants.dart';
import 'package:virtual_joystick/core/providers/auth_provider.dart';
import 'package:virtual_joystick/models/user_profile.dart';

part 'user_repository.g.dart';

@riverpod
UserRepository userRepository(Ref ref) {
  final uid = ref.watch(currentUserProvider)?.uid;
  return UserRepository(uid: uid);
}

// ── Stream the current user profile ──────────────────────────
@riverpod
Stream<UserProfile?> userProfileStream(Ref ref) {
  final repo = ref.watch(userRepositoryProvider);
  return repo.watchProfile();
}

class UserRepository {
  UserRepository({required this.uid});
  final String? uid;
  final _db = FirebaseFirestore.instance;

  DocumentReference<Map<String, dynamic>>? get _doc {
    if (uid == null) return null;
    return _db.collection(AppConstants.colUsers).doc(uid);
  }

  Stream<UserProfile?> watchProfile() {
    if (_doc == null) return const Stream.empty();
    return _doc!.snapshots().map((snap) {
      if (!snap.exists) return null;
      return UserProfile.fromFirestore(snap);
    });
  }

  Future<UserProfile?> getProfile() async {
    if (_doc == null) return null;
    final snap = await _doc!.get();
    if (!snap.exists) return null;
    return UserProfile.fromFirestore(snap);
  }

  Future<void> updateDisplayName(String name) async {
    await _doc?.update({'displayName': name});
  }

  Future<void> markPro({required bool lifetime}) async {
    await _doc?.update({
      'isPro':      true,
      'isLifetime': lifetime,
    });
  }
}
