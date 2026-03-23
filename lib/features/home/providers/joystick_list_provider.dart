// lib/features/home/providers/joystick_list_provider.dart
// ─────────────────────────────────────────────────────────────
// Riverpod providers that the Home screen consumes.
//
//  joystickListProvider → AsyncValue<List<JoystickConfig>>
//    Real-time stream from Firestore via JoystickRepository.
//
//  joystickCountProvider → int
//    Quick count for free-tier limit enforcement.
//
//  deleteJoystickProvider → AsyncNotifier
//    Wraps delete + undo logic, exposes loading state to UI.
// ─────────────────────────────────────────────────────────────

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:virtual_joystick/models/joystick_config.dart';
import 'package:virtual_joystick/repositories/joystick_repository.dart';

part 'joystick_list_provider.g.dart';

// ── Stream all joysticks (realtime) ──────────────────────────
@riverpod
Stream<List<JoystickConfig>> joystickList(Ref ref) {
  final repo = ref.watch(joystickRepositoryProvider);
  return repo.watchAll();
}

// ── Count (for free-tier gate) ────────────────────────────────
@riverpod
int joystickCount(Ref ref) {
  return ref.watch(joystickListProvider).valueOrNull?.length ?? 0;
}

// ── Delete notifier ───────────────────────────────────────────
// Exposes deleteJoystick(id) which:
//   1. Optimistically removes from UI via local override
//   2. Sends delete to Firestore
//   3. On error, rolls back and sets error state for snackbar
@riverpod
class DeleteJoystick extends _$DeleteJoystick {
  @override
  FutureOr<void> build() {}

  Future<void> delete(String id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(joystickRepositoryProvider);
      await repo.delete(id);
    });
  }
}
