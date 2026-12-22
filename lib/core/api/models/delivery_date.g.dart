// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_date.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryDate _$DeliveryDateFromJson(Map<String, dynamic> json) => DeliveryDate(
  municipalityId: json['municipality_id'] as String?,
  date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
  windowCount: (json['window_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$DeliveryDateToJson(DeliveryDate instance) =>
    <String, dynamic>{
      'municipality_id': instance.municipalityId,
      'date': instance.date?.toIso8601String(),
      'window_count': instance.windowCount,
    };
