// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'board_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BoardProfileImpl _$$BoardProfileImplFromJson(Map<String, dynamic> json) =>
    _$BoardProfileImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      supportedFeatures: (json['supportedFeatures'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      pinMap: (json['pinMap'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const {},
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$$BoardProfileImplToJson(_$BoardProfileImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'supportedFeatures': instance.supportedFeatures,
      'pinMap': instance.pinMap,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
    };
