import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../models/joystick_config.dart';

part 'wizard_providers.g.dart';

/// Represents the 3 steps of our Wizard form
enum WizardStep {
  chooseBoard, // Step 1: Select WiFi/BLE/Classic and Board type
  probeBoard, // Step 2: Connect and analyze the capabilities
  buildLayout, // Step 3: Map features to UI widgets
}

/// Tracks which step of the Wizard the user is currently on
@riverpod
class WizardStepController extends _$WizardStepController {
  @override
  WizardStep build() => WizardStep.chooseBoard;

  void next() {
    if (state == WizardStep.chooseBoard) {
      state = WizardStep.probeBoard;
    } else if (state == WizardStep.probeBoard) {
      state = WizardStep.buildLayout;
    }
  }

  void previous() {
    if (state == WizardStep.buildLayout) {
      state = WizardStep.probeBoard;
    } else if (state == WizardStep.probeBoard) {
      state = WizardStep.chooseBoard;
    }
  }
}

/// Holds the in-progress Joystick configuration while the user builds it
@riverpod
class DraftJoystickConfig extends _$DraftJoystickConfig {
  @override
  JoystickConfig build() {
    // Return an initial empty state
    return JoystickConfig(
      id: '',
      name: 'New Joystick',
      boardType: 'Unknown',
      features: [],
      protocol: 'wifi_tcp',
      layout: [],
      createdAt: DateTime.now(),
    );
  }

  void updateName(String name) {
    state = state.copyWith(name: name);
  }

  void updateProtocol(String protocol) {
    state = state.copyWith(protocol: protocol);
  }

  void updateBoardType(String boardType) {
    state = state.copyWith(boardType: boardType);
  }

  void updateFeatures(List<String> features) {
    state = state.copyWith(features: features);
  }

  void updateLayout(List<WidgetConfig> layout) {
    state = state.copyWith(layout: layout);
  }
}
