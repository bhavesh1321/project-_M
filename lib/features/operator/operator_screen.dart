import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:virtual_joystick/models/joystick_config.dart';
import 'package:virtual_joystick/widgets/slider_control_widget.dart';
import 'package:virtual_joystick/widgets/thumbstick_widget.dart';
import 'package:virtual_joystick/widgets/toggle_button_widget.dart';

import 'operator_runtime_controller.dart';
import 'packet_builder.dart';

class OperatorScreen extends ConsumerStatefulWidget {
  final JoystickConfig config;

  const OperatorScreen({super.key, required this.config});

  @override
  ConsumerState<OperatorScreen> createState() => _OperatorScreenState();
}

class _OperatorScreenState extends ConsumerState<OperatorScreen> {
  @override
  void initState() {
    super.initState();
    // Lock to landscape and hide system UI
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    // Restore portrait mode and system UI when leaving
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  void _sendCurrentState() {
    final packet = PacketBuilder.buildJsonPacket();
    ref.read(operatorRuntimeControllerProvider.notifier).sendPacket(packet);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          _buildLayoutEngine(),
          _buildHealthBadge(), // Connection health & latency UI
          _buildEmergencyStop(), // E-Stop button
        ],
      ),
    );
  }

  Widget _buildLayoutEngine() {
    return Stack(
      children: widget.config.layout.map((widgetConfig) {
        return Positioned(
          left: widgetConfig.xPos,
          top: widgetConfig.yPos,
          child: _buildActiveWidget(widgetConfig),
        );
      }).toList(),
    );
  }

  Widget _buildActiveWidget(WidgetConfig widgetConfig) {
    switch (widgetConfig.type) {
      case 'thumbstick':
        return ThumbstickWidget(
          size: widgetConfig.width,
          onPositionChanged: (x, y) {
            // Wire gestures to the PacketBuilder
            PacketBuilder.updateAxis(widgetConfig.id, x, y);
            _sendCurrentState();
          },
        );
      case 'slider':
        return SliderControlWidget(
          min: widgetConfig.properties['min']?.toDouble() ?? 0.0,
          max: widgetConfig.properties['max']?.toDouble() ?? 180.0,
          onValueChanged: (val) {
            PacketBuilder.updateValue(widgetConfig.id, val);
            _sendCurrentState();
          },
        );
      case 'toggle':
        return ToggleButtonWidget(
          onToggled: (isOn) {
            PacketBuilder.updateState(widgetConfig.id, isOn);
            _sendCurrentState();
          },
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildHealthBadge() {
    final runtime = ref.watch(operatorRuntimeControllerProvider);
    final healthy = runtime.isConnected && runtime.latencyMs <= 120;
    final color = healthy ? Colors.green : Colors.orange;
    final icon = healthy ? Icons.wifi : Icons.wifi_off;
    final label = runtime.isConnected ? 'Connected' : 'Disconnected';
    final latency = runtime.latencyMs > 0 ? ' ${runtime.latencyMs}ms' : '';

    return Positioned(
      top: 20,
      left: 20,
      child: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 8),
              Text('$label$latency',
                  style: TextStyle(
                      color: color,
                      fontSize: 12,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmergencyStop() {
    return Positioned(
      top: 20,
      right: 20,
      child: SafeArea(
        child: GestureDetector(
          onDoubleTap: () {
            // Trigger heavy haptic feedback
            HapticFeedback.heavyImpact();

            // Send explicit STOP command
            final stopPacket = PacketBuilder.buildEmergencyStop();
            ref
                .read(operatorRuntimeControllerProvider.notifier)
                .sendEmergencyStop(stopPacket);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                  content: Text('EMERGENCY STOP ACTIVATED'),
                  backgroundColor: Colors.red),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Colors.redAccent,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.warning_amber_rounded,
                color: Colors.white, size: 36),
          ),
        ),
      ),
    );
  }
}
