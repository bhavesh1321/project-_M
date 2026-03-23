import 'package:flutter_test/flutter_test.dart';
import 'package:virtual_joystick/features/operator/packet_builder.dart';
import 'dart:convert';

void main() {
  group('PacketBuilder Tests', () {
    test('updateAxis should format x and y to 2 decimal places', () {
      PacketBuilder.updateAxis('thumb1', 0.5555, -0.1234);
      final packetStr = PacketBuilder.buildJsonPacket();
      final packetJson = jsonDecode(packetStr);

      expect(packetJson['data']['thumb1']['x'], 0.56); // Rounded
      expect(packetJson['data']['thumb1']['y'], -0.12); // Rounded
    });

    test('buildEmergencyStop should return exact ESTOP payload', () {
      final stopStr = PacketBuilder.buildEmergencyStop();
      final stopJson = jsonDecode(stopStr);

      expect(stopJson['cmd'], 'ESTOP');
    });
  });
}
