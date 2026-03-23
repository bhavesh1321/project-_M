// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wizard_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$wizardStepControllerHash() =>
    r'b1f3d91cddcb8efc4be945115c12bc612a2318b9';

/// Tracks which step of the Wizard the user is currently on
///
/// Copied from [WizardStepController].
@ProviderFor(WizardStepController)
final wizardStepControllerProvider =
    AutoDisposeNotifierProvider<WizardStepController, WizardStep>.internal(
  WizardStepController.new,
  name: r'wizardStepControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$wizardStepControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$WizardStepController = AutoDisposeNotifier<WizardStep>;
String _$draftJoystickConfigHash() =>
    r'e664a302f8020c8712216c74eb79728bec91ee78';

/// Holds the in-progress Joystick configuration while the user builds it
///
/// Copied from [DraftJoystickConfig].
@ProviderFor(DraftJoystickConfig)
final draftJoystickConfigProvider =
    AutoDisposeNotifierProvider<DraftJoystickConfig, JoystickConfig>.internal(
  DraftJoystickConfig.new,
  name: r'draftJoystickConfigProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$draftJoystickConfigHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DraftJoystickConfig = AutoDisposeNotifier<JoystickConfig>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
