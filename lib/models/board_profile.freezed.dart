// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'board_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BoardProfile _$BoardProfileFromJson(Map<String, dynamic> json) {
  return _BoardProfile.fromJson(json);
}

/// @nodoc
mixin _$BoardProfile {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  List<String> get supportedFeatures => throw _privateConstructorUsedError;
  Map<String, int> get pinMap => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BoardProfileCopyWith<BoardProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BoardProfileCopyWith<$Res> {
  factory $BoardProfileCopyWith(
          BoardProfile value, $Res Function(BoardProfile) then) =
      _$BoardProfileCopyWithImpl<$Res, BoardProfile>;
  @useResult
  $Res call(
      {String id,
      String name,
      String type,
      List<String> supportedFeatures,
      Map<String, int> pinMap,
      String? description,
      String? imageUrl});
}

/// @nodoc
class _$BoardProfileCopyWithImpl<$Res, $Val extends BoardProfile>
    implements $BoardProfileCopyWith<$Res> {
  _$BoardProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? supportedFeatures = null,
    Object? pinMap = null,
    Object? description = freezed,
    Object? imageUrl = freezed,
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
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      supportedFeatures: null == supportedFeatures
          ? _value.supportedFeatures
          : supportedFeatures // ignore: cast_nullable_to_non_nullable
              as List<String>,
      pinMap: null == pinMap
          ? _value.pinMap
          : pinMap // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BoardProfileImplCopyWith<$Res>
    implements $BoardProfileCopyWith<$Res> {
  factory _$$BoardProfileImplCopyWith(
          _$BoardProfileImpl value, $Res Function(_$BoardProfileImpl) then) =
      __$$BoardProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String type,
      List<String> supportedFeatures,
      Map<String, int> pinMap,
      String? description,
      String? imageUrl});
}

/// @nodoc
class __$$BoardProfileImplCopyWithImpl<$Res>
    extends _$BoardProfileCopyWithImpl<$Res, _$BoardProfileImpl>
    implements _$$BoardProfileImplCopyWith<$Res> {
  __$$BoardProfileImplCopyWithImpl(
      _$BoardProfileImpl _value, $Res Function(_$BoardProfileImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? supportedFeatures = null,
    Object? pinMap = null,
    Object? description = freezed,
    Object? imageUrl = freezed,
  }) {
    return _then(_$BoardProfileImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      supportedFeatures: null == supportedFeatures
          ? _value._supportedFeatures
          : supportedFeatures // ignore: cast_nullable_to_non_nullable
              as List<String>,
      pinMap: null == pinMap
          ? _value._pinMap
          : pinMap // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BoardProfileImpl implements _BoardProfile {
  const _$BoardProfileImpl(
      {required this.id,
      required this.name,
      required this.type,
      final List<String> supportedFeatures = const [],
      final Map<String, int> pinMap = const {},
      this.description,
      this.imageUrl})
      : _supportedFeatures = supportedFeatures,
        _pinMap = pinMap;

  factory _$BoardProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$BoardProfileImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String type;
  final List<String> _supportedFeatures;
  @override
  @JsonKey()
  List<String> get supportedFeatures {
    if (_supportedFeatures is EqualUnmodifiableListView)
      return _supportedFeatures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_supportedFeatures);
  }

  final Map<String, int> _pinMap;
  @override
  @JsonKey()
  Map<String, int> get pinMap {
    if (_pinMap is EqualUnmodifiableMapView) return _pinMap;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_pinMap);
  }

  @override
  final String? description;
  @override
  final String? imageUrl;

  @override
  String toString() {
    return 'BoardProfile(id: $id, name: $name, type: $type, supportedFeatures: $supportedFeatures, pinMap: $pinMap, description: $description, imageUrl: $imageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BoardProfileImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality()
                .equals(other._supportedFeatures, _supportedFeatures) &&
            const DeepCollectionEquality().equals(other._pinMap, _pinMap) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      type,
      const DeepCollectionEquality().hash(_supportedFeatures),
      const DeepCollectionEquality().hash(_pinMap),
      description,
      imageUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BoardProfileImplCopyWith<_$BoardProfileImpl> get copyWith =>
      __$$BoardProfileImplCopyWithImpl<_$BoardProfileImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BoardProfileImplToJson(
      this,
    );
  }
}

abstract class _BoardProfile implements BoardProfile {
  const factory _BoardProfile(
      {required final String id,
      required final String name,
      required final String type,
      final List<String> supportedFeatures,
      final Map<String, int> pinMap,
      final String? description,
      final String? imageUrl}) = _$BoardProfileImpl;

  factory _BoardProfile.fromJson(Map<String, dynamic> json) =
      _$BoardProfileImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get type;
  @override
  List<String> get supportedFeatures;
  @override
  Map<String, int> get pinMap;
  @override
  String? get description;
  @override
  String? get imageUrl;
  @override
  @JsonKey(ignore: true)
  _$$BoardProfileImplCopyWith<_$BoardProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
