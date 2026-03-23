import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/joystick_config.dart';
import '../../../widgets/thumbstick_widget.dart';
import '../../../widgets/slider_control_widget.dart';
import '../../../widgets/toggle_button_widget.dart';
import 'providers/wizard_providers.dart';

class DraggableCanvas extends ConsumerWidget {
  const DraggableCanvas({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(draftJoystickConfigProvider);

    return Container(
      color: Colors.grey[900], // Dark canvas background
      child: Stack(
        children: config.layout.map((widgetConfig) {
          return Positioned(
            left: widgetConfig.xPos,
            top: widgetConfig.yPos,
            child: GestureDetector(
              onPanUpdate: (details) {
                // Handle dragging logic
                final updatedLayout = config.layout.map((w) {
                  if (w.id == widgetConfig.id) {
                    return w.copyWith(
                      xPos: w.xPos + details.delta.dx,
                      yPos: w.yPos + details.delta.dy,
                    );
                  }
                  return w;
                }).toList();

                // Update Riverpod state with new positions
                ref
                    .read(draftJoystickConfigProvider.notifier)
                    .updateLayout(updatedLayout);
              },
              child: _buildPreviewWidget(widgetConfig),
            ),
          );
        }).toList(),
      ),
    );
  }

  // Maps the config type to a placeholder UI for the canvas
  Widget _buildPreviewWidget(WidgetConfig config) {
    switch (config.type) {
      case 'thumbstick':
        return IgnorePointer(
          child: ThumbstickWidget(
            size: config.width,
            onPositionChanged: (x, y) {}, // Preview only doesn't send data
          ),
        );
      case 'slider':
        return IgnorePointer(
          child: SizedBox(
            width: config.width,
            child: SliderControlWidget(
              onValueChanged: (v) {},
            ),
          ),
        );
      case 'toggle':
        return IgnorePointer(
          child: ToggleButtonWidget(
            onToggled: (v) {},
          ),
        );
      default:
        return Container(width: 50, height: 50, color: Colors.red);
    }
  }
}
