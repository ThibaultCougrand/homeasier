// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_it.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PostItImpl _$$PostItImplFromJson(Map<String, dynamic> json) => _$PostItImpl(
      id: json['id'] as String? ?? "",
      text: json['text'] as String,
      author: json['author'] as String,
      lastUpdate: DateTime.parse(json['lastUpdate'] as String),
      parentId: json['parentId'] as String,
    );

Map<String, dynamic> _$$PostItImplToJson(_$PostItImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'author': instance.author,
      'lastUpdate': instance.lastUpdate.toIso8601String(),
      'parentId': instance.parentId,
    };
