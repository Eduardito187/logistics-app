// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meta4.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Meta4 _$Meta4FromJson(Map<String, dynamic> json) => Meta4(
  date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
  count: (json['count'] as num?)?.toInt(),
);

Map<String, dynamic> _$Meta4ToJson(Meta4 instance) => <String, dynamic>{
  'date': instance.date?.toIso8601String(),
  'count': instance.count,
};
