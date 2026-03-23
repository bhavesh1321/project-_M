// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'joystick_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$JoystickConfigImpl _$$JoystickConfigImplFromJson(Map<String, dynamic> json) =>
    _$JoystickConfigImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      boardType: json['boardType'] as String,
      features:
          (json['features'] as List<dynamic>).map((e) => e as String).toList(),
      protocol: json['protocol'] as String,
      layout: (json['layout'] as List<dynamic>)
          .map((e) => WidgetConfig.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastUsed: json['lastUsed'] == null
          ? null
          : DateTime.parse(json['lastUsed'] as String),
    );

Map<String, dynamic> _$$JoystickConfigImplToJson(
        _$JoystickConfigImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'boardType': instance.boardType,
      'features': instance.features,
      'protocol': instance.protocol,
      'layout': instance.layout,
      'createdAt': instance.createdAt.toIso8601String(),
      'lastUsed': instance.lastUsed?.toIso8601String(),
    };

_$WidgetConfigImpl _$$WidgetConfigImplFromJson(Map<String, dynamic> json) =>
    _$WidgetConfigImpl(
      id: json['id'] as String,
      type: json['type'] as String,
      xPos: (json['xPos'] as num).toDouble(),
      yPos: (json['yPos'] as num).toDouble(),
      width: (json['width'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
      properties: json['properties'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$$WidgetConfigImplToJson(_$WidgetConfigImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'xPos': instance.xPos,
      'yPos': instance.yPos,
      'width': instance.width,
      'height': instance.height,
      'properties': instance.properties,
    };
