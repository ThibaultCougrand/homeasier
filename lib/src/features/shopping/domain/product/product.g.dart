// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductImpl _$$ProductImplFromJson(Map<String, dynamic> json) =>
    _$ProductImpl(
      id: json['id'] as String? ?? "",
      name: json['name'] as String,
      isChecked: json['isChecked'] as bool,
      isArchived: json['isArchived'] as bool,
      categoryId: json['categoryId'] as String,
      note: json['note'] as String?,
      photo: json['photo'] as String? ?? "",
      lastUpdate: DateTime.parse(json['lastUpdate'] as String),
    );

Map<String, dynamic> _$$ProductImplToJson(_$ProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'isChecked': instance.isChecked,
      'isArchived': instance.isArchived,
      'categoryId': instance.categoryId,
      'note': instance.note,
      'photo': instance.photo,
      'lastUpdate': instance.lastUpdate.toIso8601String(),
    };
