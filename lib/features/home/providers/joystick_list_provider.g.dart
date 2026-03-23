// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'joystick_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$joystickListHash() => r'a6778d9cf23e799148e52860cad5dc82d9c77535';

/// See also [joystickList].
@ProviderFor(joystickList)
final joystickListProvider =
    AutoDisposeStreamProvider<List<JoystickConfig>>.internal(
  joystickList,
  name: r'joystickListProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$joystickListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef JoystickListRef = AutoDisposeStreamProviderRef<List<JoystickConfig>>;
String _$joystickCountHash() => r'ac7ad3e31ce583c62daed9b4e100ad01ddf739a9';

/// See also [joystickCount].
@ProviderFor(joystickCount)
final joystickCountProvider = AutoDisposeProvider<int>.internal(
  joystickCount,
  name: r'joystickCountProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$joystickCountHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef JoystickCountRef = AutoDisposeProviderRef<int>;
String _$deleteJoystickHash() => r'c52b616159564fb5b976c7f2d5dc362c268e1489';

/// See also [DeleteJoystick].
@ProviderFor(DeleteJoystick)
final deleteJoystickProvider =
    AutoDisposeAsyncNotifierProvider<DeleteJoystick, void>.internal(
  DeleteJoystick.new,
  name: r'deleteJoystickProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$deleteJoystickHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DeleteJoystick = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
