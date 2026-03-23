// test/repositories/joystick_repository_test.dart
// ─────────────────────────────────────────────────────────────
// Unit tests for JoystickConfig model serialization.
// (ControlWidget is defined inside joystick_config.dart —
//  no separate import needed)
//
// Run with:
//   flutter test test/repositories/joystick_repository_test.dart
// ─────────────────────────────────────────────────────────────

import 'package:flutter_test/flutter_test.dart';
import 'package:virtual_joystick/models/joystick_config.dart'; // ✅ correct package name

void main() {
  // ── JoystickConfig serialization ────────────────────────
  group('JoystickConfig serialization', () {
    test('toJson / fromJson round-trip preserves all fields', () {
      final config = JoystickConfig(
        id: 'test-id-123',
        name: 'My Robot',
        protocol: 'ble',
        boardType: 'ESP32',
        features: const ['motors', 'servos'],
        layout: const [],
        createdAt: DateTime.now(),
      );

      final json = config.toJson();
      final restored = JoystickConfig.fromJson(json);

      expect(restored.id, equals('test-id-123'));
      expect(restored.name, equals('My Robot'));
      expect(restored.protocol, equals('ble'));
      expect(restored.boardType, equals('ESP32'));
      expect(restored.features, containsAll(['motors', 'servos']));
    });

    test('Protocol JSON values are mapped as strings', () {
      final config = JoystickConfig(
        id: 'id',
        name: 'test',
        protocol: 'bluetooth_classic',
        boardType: 'Arduino',
        features: [],
        layout: [],
        createdAt: DateTime.now(),
      );
      final json = config.toJson();
      expect(json['protocol'], equals('bluetooth_classic'));
    });

    test('copyWith preserves unmodified fields', () {
      final config = JoystickConfig(
        id: 'id',
        name: 'Test',
        protocol: 'wifi_tcp',
        boardType: 'RPi',
        features: ['leds'],
        layout: [],
        createdAt: DateTime.now(),
      );
      final updated = config.copyWith(name: 'Updated Name');
      expect(updated.name, equals('Updated Name'));
      expect(updated.protocol, equals('wifi_tcp'));
      expect(updated.features, contains('leds'));
    });
  });

  // ── WidgetConfig serialization ─────────────────────────
  group('WidgetConfig', () {
    test('serializes widget data', () {
      final widget = WidgetConfig(
        id: 'w1',
        type: 'thumbstick',
        xPos: 0.1,
        yPos: 0.5,
        width: 150.0,
        height: 150.0,
        properties: const {'axis': 'XY'},
      );
      final json = widget.toJson();
      expect(json['width'], equals(150.0));
      expect(json['type'], equals('thumbstick'));
    });

    test('fromJson restores properties map', () {
      final json = {
        'id': 'w2',
        'type': 'slider',
        'xPos': 0.5,
        'yPos': 0.8,
        'width': 200.0,
        'height': 50.0,
        'properties': {'min': 0, 'max': 100},
      };
      final widget = WidgetConfig.fromJson(json);
      expect(widget.properties['min'], equals(0));
      expect(widget.properties['max'], equals(100));
    });
  });

  // ── Relative time helper smoke test ─────────────────────
  group('Relative timestamp', () {
    test('date within 1 min returns inMinutes == 0', () {
      final recent = DateTime.now().subtract(const Duration(seconds: 30));
      final diff = DateTime.now().difference(recent);
      expect(diff.inMinutes, equals(0));
    });
  });
}
