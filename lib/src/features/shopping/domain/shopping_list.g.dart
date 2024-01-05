// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_ShoppingList _$$_ShoppingListFromJson(Map<String, dynamic> json) =>
    _$_ShoppingList(
      id: json['id'] as String,
      name: json['name'] as String,
      position: json['position'] as int,
      lastUpdate: DateTime.parse(json['lastUpdate'] as String),
      sharedWith: (json['sharedWith'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$_ShoppingListToJson(_$_ShoppingList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'position': instance.position,
      'lastUpdate': instance.lastUpdate.toIso8601String(),
      'sharedWith': instance.sharedWith,
    };
