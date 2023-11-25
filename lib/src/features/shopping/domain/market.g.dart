// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'market.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_Market _$$_MarketFromJson(Map<String, dynamic> json) => _$_Market(
      id: json['id'] as int,
      name: json['name'] as String,
      position: json['position'] as int,
      lastUpdate: DateTime.parse(json['lastUpdate'] as String),
    );

Map<String, dynamic> _$$_MarketToJson(_$_Market instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'position': instance.position,
      'lastUpdate': instance.lastUpdate.toIso8601String(),
    };
