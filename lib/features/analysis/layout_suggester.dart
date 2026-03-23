// lib/features/analysis/layout_suggester.dart
import '../../models/joystick_config.dart';

class LayoutSuggester {
  /// Takes the features array from the board probe (e.g., ['Motors', 'LEDs', 'Servo'])
  /// and returns a list of suggested WidgetConfigs.
  static List<WidgetConfig> generateSuggestedLayout(
      List<String> boardFeatures) {
    List<WidgetConfig> suggestedWidgets = [];
    double currentX = 20.0;
    double currentY = 50.0;

    for (String feature in boardFeatures) {
      switch (feature.toLowerCase()) {
        case 'motors':
          // Suggest a thumbstick for motor control
          suggestedWidgets.add(WidgetConfig(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            type: 'thumbstick',
            xPos: currentX,
            yPos: currentY,
            width: 150,
            height: 150,
            properties: {'axis': 'XY'},
          ));
          currentX += 170; // Move over for next widget
          break;
        case 'leds':
          // Suggest a toggle button
          suggestedWidgets.add(WidgetConfig(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            type: 'toggle',
            xPos: currentX,
            yPos: currentY,
            width: 80,
            height: 80,
            properties: {'state': 'off'},
          ));
          currentX += 100;
          break;
        case 'servo':
          // Suggest a slider for 0-180 degree control
          suggestedWidgets.add(WidgetConfig(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            type: 'slider',
            xPos: currentX,
            yPos: currentY + 100,
            width: 200,
            height: 50,
            properties: {'min': 0, 'max': 180},
          ));
          break;
      }
    }
    return suggestedWidgets;
  }
}
