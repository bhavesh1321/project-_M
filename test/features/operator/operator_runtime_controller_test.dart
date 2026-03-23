import 'package:flutter_test/flutter_test.dart';
import 'package:virtual_joystick/features/operator/operator_comm_service.dart';
import 'package:virtual_joystick/features/operator/operator_runtime_controller.dart';

void main() {
  test('sendPacket updates last packet and latency', () async {
    final controller = OperatorRuntimeController(
      commService: OperatorCommService(),
    );

    await controller.sendPacket('{"cmd":"update"}');
    await Future<void>.delayed(const Duration(milliseconds: 5));

    expect(controller.state.lastPacket, '{"cmd":"update"}');
    expect(controller.state.isConnected, isTrue);
    expect(controller.state.latencyMs, greaterThan(0));

    controller.dispose();
  });

  test('sendEmergencyStop forwards packet update', () async {
    final controller = OperatorRuntimeController(
      commService: OperatorCommService(),
    );

    await controller.sendEmergencyStop('{"cmd":"ESTOP"}');

    expect(controller.state.lastPacket, '{"cmd":"ESTOP"}');
    expect(controller.state.lastUpdatedAt, isNotNull);

    controller.dispose();
  });
}
