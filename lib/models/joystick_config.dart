// lib/models/joystick_config.dart
// ─────────────────────────────────────────────────────────────
// Immutable model for a saved joystick configuration.
// Stored at: Firestore  users/{uid}/joysticks/{jid}
//            Hive cache joysticks_box  key = 'joystick_{id}'
//
// !! RULE: part directives MUST be relative filenames, never
//          'package:...' URIs.  The generator writes the output
//          file next to the source file — a relative path is the
//          only correct way to reference it.
//
// Regenerate after any change:
//   dart run build_runner build --delete-conflicting-outputs
// ─────────────────────────────────────────────────────────────

import 'package:freezed_annotation/freezed_annotation.dart';

part 'joystick_config.freezed.dart';
part 'joystick_config.g.dart';

@freezed
abstract class JoystickConfig with _$JoystickConfig {
  const factory JoystickConfig({
    required String id,
    required String name,
    required String boardType,
    required List<String> features,
    required String protocol,
    required List<WidgetConfig> layout,
    required DateTime createdAt,
    DateTime? lastUsed,
  }) = _JoystickConfig;

  factory JoystickConfig.fromJson(Map<String, dynamic> json) =>
      _$JoystickConfigFromJson(json);
}

@freezed
abstract class WidgetConfig with _$WidgetConfig {
  const factory WidgetConfig({
    required String id,
    required String type, // e.g., 'thumbstick', 'slider', 'toggle'
    required double xPos,
    required double yPos,
    required double width,
    required double height,
    required Map<String, dynamic> properties, // Holds specific pins/channels
  }) = _WidgetConfig;

  factory WidgetConfig.fromJson(Map<String, dynamic> json) =>
      _$WidgetConfigFromJson(json);
}
