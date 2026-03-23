import 'dart:async';
import 'dart:math';

class OperatorCommService {
  final _random = Random();
  final _latencyController = StreamController<int>.broadcast();

  Stream<int> get latencyStream => _latencyController.stream;

  Future<void> send(String packet) async {
    // Simulate transport/ACK latency until Sprint 2 connection stack is integrated.
    final simulatedLatencyMs = 20 + _random.nextInt(90);
    await Future<void>.delayed(Duration(milliseconds: simulatedLatencyMs));
    _latencyController.add(simulatedLatencyMs);
  }

  void dispose() {
    _latencyController.close();
  }
}
