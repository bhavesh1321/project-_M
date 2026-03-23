import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:virtual_joystick/features/operator/presentation/screens/operator_screen.dart';
import 'package:virtual_joystick/models/joystick_config.dart';
import 'package:virtual_joystick/repositories/joystick_repository.dart';

class _FakeJoystickRepository implements JoystickRepository {
  @override
  String? get uid => 'test-user';

  @override
  Future<JoystickConfig?> getById(String id) async => null;

  @override
  Future<JoystickConfig> create({
    required String name,
    required String protocol,
    required String boardType,
    required List<String> features,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<void> delete(String id) {
    throw UnimplementedError();
  }

  @override
  Future<void> touchLastUsed(String id) {
    throw UnimplementedError();
  }

  @override
  Future<void> update(JoystickConfig config) {
    throw UnimplementedError();
  }

  @override
  Stream<List<JoystickConfig>> watchAll() {
    throw UnimplementedError();
  }
}

void main() {
  testWidgets('shows not found state when joystick does not exist',
      (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          joystickRepositoryProvider.overrideWithValue(_FakeJoystickRepository()),
        ],
        child: const MaterialApp(
          home: OperatorScreen(joystickId: 'missing-id'),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Joystick not found'), findsOneWidget);
  });
}
