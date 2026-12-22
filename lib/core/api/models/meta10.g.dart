// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meta10.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Meta10 _$Meta10FromJson(Map<String, dynamic> json) => Meta10(
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  perPage: (json['per_page'] as num).toInt(),
  lastPage: (json['last_page'] as num).toInt(),
);

Map<String, dynamic> _$Meta10ToJson(Meta10 instance) => <String, dynamic>{
  'total': instance.total,
  'page': instance.page,
  'per_page': instance.perPage,
  'last_page': instance.lastPage,
};
