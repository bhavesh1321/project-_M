import 'dart:convert';

class PacketBuilder {
  static final Map<String, dynamic> _currentState = {};

  static void updateAxis(String widgetId, double x, double y) {
    _currentState[widgetId] = {
      'x': double.parse(x.toStringAsFixed(2)),
      'y': double.parse(y.toStringAsFixed(2)),
    };
  }

  static void updateValue(String widgetId, double val) {
    _currentState[widgetId] = double.parse(val.toStringAsFixed(2));
  }

  static void updateState(String widgetId, bool isOn) {
    _currentState[widgetId] = isOn ? 1 : 0;
  }

  static String buildJsonPacket() {
    // Packages the current state map into a compact JSON string
    return jsonEncode({
      'cmd': 'update',
      'data': _currentState,
      'ts':
          DateTime.now().millisecondsSinceEpoch // Useful for latency monitoring
    });
  }

  static String buildEmergencyStop() {
    return jsonEncode({'cmd': 'ESTOP'});
  }
}
