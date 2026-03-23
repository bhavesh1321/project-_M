import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:virtual_joystick/features/operator/packet_builder.dart';

void main() {
  group('PacketBuilder', () {
    test('buildJsonPacket includes updated axis/value/state payload', () {
      PacketBuilder.updateAxis('joy_1', 0.1234, -0.9876);
      PacketBuilder.updateValue('slider_1', 42.678);
      PacketBuilder.updateState('toggle_1', true);

      final payload = jsonDecode(PacketBuilder.buildJsonPacket());

      expect(payload['cmd'], 'update');
      expect(payload['data']['joy_1']['x'], 0.12);
      expect(payload['data']['joy_1']['y'], -0.99);
      expect(payload['data']['slider_1'], 42.68);
      expect(payload['data']['toggle_1'], 1);
      expect(payload['ts'], isA<int>());
    });

    test('buildEmergencyStop produces ESTOP command', () {
      final payload = jsonDecode(PacketBuilder.buildEmergencyStop());
      expect(payload, {'cmd': 'ESTOP'});
    });
  });
}
