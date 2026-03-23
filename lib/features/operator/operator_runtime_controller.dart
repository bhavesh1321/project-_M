import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'operator_comm_service.dart';
import 'operator_runtime_state.dart';

final operatorCommServiceProvider = Provider.autoDispose<OperatorCommService>(
  (ref) {
    final service = OperatorCommService();
    ref.onDispose(service.dispose);
    return service;
  },
);

final operatorRuntimeControllerProvider = StateNotifierProvider.autoDispose<
    OperatorRuntimeController, OperatorRuntimeState>(
  (ref) => OperatorRuntimeController(
    commService: ref.watch(operatorCommServiceProvider),
  ),
);

class OperatorRuntimeController extends StateNotifier<OperatorRuntimeState> {
  OperatorRuntimeController({required OperatorCommService commService})
      : _commService = commService,
        super(OperatorRuntimeState.initial()) {
    _latencySub = _commService.latencyStream.listen((latency) {
      state = state.copyWith(
        isConnected: true,
        latencyMs: latency,
        lastUpdatedAt: DateTime.now(),
      );
    });
  }

  final OperatorCommService _commService;
  StreamSubscription<int>? _latencySub;

  Future<void> sendPacket(String packet) async {
    await _commService.send(packet);
    state = state.copyWith(
      lastPacket: packet,
      lastUpdatedAt: DateTime.now(),
    );
  }

  Future<void> sendEmergencyStop(String packet) async {
    await sendPacket(packet);
  }

  @override
  void dispose() {
    _latencySub?.cancel();
    super.dispose();
  }
}
