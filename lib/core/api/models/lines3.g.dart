// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lines3.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Lines3 _$Lines3FromJson(Map<String, dynamic> json) => Lines3(
  sku: json['sku'] as String,
  accepted: (json['accepted'] as num).toInt(),
  expiresAt: json['expires_at'] == null
      ? null
      : DateTime.parse(json['expires_at'] as String),
);

Map<String, dynamic> _$Lines3ToJson(Lines3 instance) => <String, dynamic>{
  'sku': instance.sku,
  'accepted': instance.accepted,
  'expires_at': instance.expiresAt?.toIso8601String(),
};
