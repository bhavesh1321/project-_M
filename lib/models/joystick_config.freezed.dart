// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'joystick_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

JoystickConfig _$JoystickConfigFromJson(Map<String, dynamic> json) {
  return _JoystickConfig.fromJson(json);
}

/// @nodoc
mixin _$JoystickConfig {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get boardType => throw _privateConstructorUsedError;
  List<String> get features => throw _privateConstructorUsedError;
  String get protocol => throw _privateConstructorUsedError;
  List<WidgetConfig> get layout => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get lastUsed => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $JoystickConfigCopyWith<JoystickConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JoystickConfigCopyWith<$Res> {
  factory $JoystickConfigCopyWith(
          JoystickConfig value, $Res Function(JoystickConfig) then) =
      _$JoystickConfigCopyWithImpl<$Res, JoystickConfig>;
  @useResult
  $Res call(
      {String id,
      String name,
      String boardType,
      List<String> features,
      String protocol,
      List<WidgetConfig> layout,
      DateTime createdAt,
      DateTime? lastUsed});
}

/// @nodoc
class _$JoystickConfigCopyWithImpl<$Res, $Val extends JoystickConfig>
    implements $JoystickConfigCopyWith<$Res> {
  _$JoystickConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? boardType = null,
    Object? features = null,
    Object? protocol = null,
    Object? layout = null,
    Object? createdAt = null,
    Object? lastUsed = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      boardType: null == boardType
          ? _value.boardType
          : boardType // ignore: cast_nullable_to_non_nullable
              as String,
      features: null == features
          ? _value.features
          : features // ignore: cast_nullable_to_non_nullable
              as List<String>,
      protocol: null == protocol
          ? _value.protocol
          : protocol // ignore: cast_nullable_to_non_nullable
              as String,
      layout: null == layout
          ? _value.layout
          : layout // ignore: cast_nullable_to_non_nullable
              as List<WidgetConfig>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastUsed: freezed == lastUsed
          ? _value.lastUsed
          : lastUsed // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$JoystickConfigImplCopyWith<$Res>
    implements $JoystickConfigCopyWith<$Res> {
  factory _$$JoystickConfigImplCopyWith(_$JoystickConfigImpl value,
          $Res Function(_$JoystickConfigImpl) then) =
      __$$JoystickConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String boardType,
      List<String> features,
      String protocol,
      List<WidgetConfig> layout,
      DateTime createdAt,
      DateTime? lastUsed});
}

/// @nodoc
class __$$JoystickConfigImplCopyWithImpl<$Res>
    extends _$JoystickConfigCopyWithImpl<$Res, _$JoystickConfigImpl>
    implements _$$JoystickConfigImplCopyWith<$Res> {
  __$$JoystickConfigImplCopyWithImpl(
      _$JoystickConfigImpl _value, $Res Function(_$JoystickConfigImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? boardType = null,
    Object? features = null,
    Object? protocol = null,
    Object? layout = null,
    Object? createdAt = null,
    Object? lastUsed = freezed,
  }) {
    return _then(_$JoystickConfigImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      boardType: null == boardType
          ? _value.boardType
          : boardType // ignore: cast_nullable_to_non_nullable
              as String,
      features: null == features
          ? _value._features
          : features // ignore: cast_nullable_to_non_nullable
              as List<String>,
      protocol: null == protocol
          ? _value.protocol
          : protocol // ignore: cast_nullable_to_non_nullable
              as String,
      layout: null == layout
          ? _value._layout
          : layout // ignore: cast_nullable_to_non_nullable
              as List<WidgetConfig>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastUsed: freezed == lastUsed
          ? _value.lastUsed
          : lastUsed // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$JoystickConfigImpl implements _JoystickConfig {
  const _$JoystickConfigImpl(
      {required this.id,
      required this.name,
      required this.boardType,
      required final List<String> features,
      required this.protocol,
      required final List<WidgetConfig> layout,
      required this.createdAt,
      this.lastUsed})
      : _features = features,
        _layout = layout;

  factory _$JoystickConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$JoystickConfigImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String boardType;
  final List<String> _features;
  @override
  List<String> get features {
    if (_features is EqualUnmodifiableListView) return _features;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_features);
  }

  @override
  final String protocol;
  final List<WidgetConfig> _layout;
  @override
  List<WidgetConfig> get layout {
    if (_layout is EqualUnmodifiableListView) return _layout;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_layout);
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime? lastUsed;

  @override
  String toString() {
    return 'JoystickConfig(id: $id, name: $name, boardType: $boardType, features: $features, protocol: $protocol, layout: $layout, createdAt: $createdAt, lastUsed: $lastUsed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JoystickConfigImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.boardType, boardType) ||
                other.boardType == boardType) &&
            const DeepCollectionEquality().equals(other._features, _features) &&
            (identical(other.protocol, protocol) ||
                other.protocol == protocol) &&
            const DeepCollectionEquality().equals(other._layout, _layout) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.lastUsed, lastUsed) ||
                other.lastUsed == lastUsed));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      boardType,
      const DeepCollectionEquality().hash(_features),
      protocol,
      const DeepCollectionEquality().hash(_layout),
      createdAt,
      lastUsed);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$JoystickConfigImplCopyWith<_$JoystickConfigImpl> get copyWith =>
      __$$JoystickConfigImplCopyWithImpl<_$JoystickConfigImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JoystickConfigImplToJson(
      this,
    );
  }
}

abstract class _JoystickConfig implements JoystickConfig {
  const factory _JoystickConfig(
      {required final String id,
      required final String name,
      required final String boardType,
      required final List<String> features,
      required final String protocol,
      required final List<WidgetConfig> layout,
      required final DateTime createdAt,
      final DateTime? lastUsed}) = _$JoystickConfigImpl;

  factory _JoystickConfig.fromJson(Map<String, dynamic> json) =
      _$JoystickConfigImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get boardType;
  @override
  List<String> get features;
  @override
  String get protocol;
  @override
  List<WidgetConfig> get layout;
  @override
  DateTime get createdAt;
  @override
  DateTime? get lastUsed;
  @override
  @JsonKey(ignore: true)
  _$$JoystickConfigImplCopyWith<_$JoystickConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WidgetConfig _$WidgetConfigFromJson(Map<String, dynamic> json) {
  return _WidgetConfig.fromJson(json);
}

/// @nodoc
mixin _$WidgetConfig {
  String get id => throw _privateConstructorUsedError;
  String get type =>
      throw _privateConstructorUsedError; // e.g., 'thumbstick', 'slider', 'toggle'
  double get xPos => throw _privateConstructorUsedError;
  double get yPos => throw _privateConstructorUsedError;
  double get width => throw _privateConstructorUsedError;
  double get height => throw _privateConstructorUsedError;
  Map<String, dynamic> get properties => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WidgetConfigCopyWith<WidgetConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WidgetConfigCopyWith<$Res> {
  factory $WidgetConfigCopyWith(
          WidgetConfig value, $Res Function(WidgetConfig) then) =
      _$WidgetConfigCopyWithImpl<$Res, WidgetConfig>;
  @useResult
  $Res call(
      {String id,
      String type,
      double xPos,
      double yPos,
      double width,
      double height,
      Map<String, dynamic> properties});
}

/// @nodoc
class _$WidgetConfigCopyWithImpl<$Res, $Val extends WidgetConfig>
    implements $WidgetConfigCopyWith<$Res> {
  _$WidgetConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? xPos = null,
    Object? yPos = null,
    Object? width = null,
    Object? height = null,
    Object? properties = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      xPos: null == xPos
          ? _value.xPos
          : xPos // ignore: cast_nullable_to_non_nullable
              as double,
      yPos: null == yPos
          ? _value.yPos
          : yPos // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      properties: null == properties
          ? _value.properties
          : properties // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WidgetConfigImplCopyWith<$Res>
    implements $WidgetConfigCopyWith<$Res> {
  factory _$$WidgetConfigImplCopyWith(
          _$WidgetConfigImpl value, $Res Function(_$WidgetConfigImpl) then) =
      __$$WidgetConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String type,
      double xPos,
      double yPos,
      double width,
      double height,
      Map<String, dynamic> properties});
}

/// @nodoc
class __$$WidgetConfigImplCopyWithImpl<$Res>
    extends _$WidgetConfigCopyWithImpl<$Res, _$WidgetConfigImpl>
    implements _$$WidgetConfigImplCopyWith<$Res> {
  __$$WidgetConfigImplCopyWithImpl(
      _$WidgetConfigImpl _value, $Res Function(_$WidgetConfigImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? xPos = null,
    Object? yPos = null,
    Object? width = null,
    Object? height = null,
    Object? properties = null,
  }) {
    return _then(_$WidgetConfigImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      xPos: null == xPos
          ? _value.xPos
          : xPos // ignore: cast_nullable_to_non_nullable
              as double,
      yPos: null == yPos
          ? _value.yPos
          : yPos // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      properties: null == properties
          ? _value._properties
          : properties // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WidgetConfigImpl implements _WidgetConfig {
  const _$WidgetConfigImpl(
      {required this.id,
      required this.type,
      required this.xPos,
      required this.yPos,
      required this.width,
      required this.height,
      required final Map<String, dynamic> properties})
      : _properties = properties;

  factory _$WidgetConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$WidgetConfigImplFromJson(json);

  @override
  final String id;
  @override
  final String type;
// e.g., 'thumbstick', 'slider', 'toggle'
  @override
  final double xPos;
  @override
  final double yPos;
  @override
  final double width;
  @override
  final double height;
  final Map<String, dynamic> _properties;
  @override
  Map<String, dynamic> get properties {
    if (_properties is EqualUnmodifiableMapView) return _properties;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_properties);
  }

  @override
  String toString() {
    return 'WidgetConfig(id: $id, type: $type, xPos: $xPos, yPos: $yPos, width: $width, height: $height, properties: $properties)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WidgetConfigImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.xPos, xPos) || other.xPos == xPos) &&
            (identical(other.yPos, yPos) || other.yPos == yPos) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height) &&
            const DeepCollectionEquality()
                .equals(other._properties, _properties));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, type, xPos, yPos, width,
      height, const DeepCollectionEquality().hash(_properties));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WidgetConfigImplCopyWith<_$WidgetConfigImpl> get copyWith =>
      __$$WidgetConfigImplCopyWithImpl<_$WidgetConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WidgetConfigImplToJson(
      this,
    );
  }
}

abstract class _WidgetConfig implements WidgetConfig {
  const factory _WidgetConfig(
      {required final String id,
      required final String type,
      required final double xPos,
      required final double yPos,
      required final double width,
      required final double height,
      required final Map<String, dynamic> properties}) = _$WidgetConfigImpl;

  factory _WidgetConfig.fromJson(Map<String, dynamic> json) =
      _$WidgetConfigImpl.fromJson;

  @override
  String get id;
  @override
  String get type;
  @override // e.g., 'thumbstick', 'slider', 'toggle'
  double get xPos;
  @override
  double get yPos;
  @override
  double get width;
  @override
  double get height;
  @override
  Map<String, dynamic> get properties;
  @override
  @JsonKey(ignore: true)
  _$$WidgetConfigImplCopyWith<_$WidgetConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
