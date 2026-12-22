// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meta11.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Meta11 _$Meta11FromJson(Map<String, dynamic> json) => Meta11(
  count: (json['count'] as num?)?.toInt(),
  accepted: (json['accepted'] as num?)?.toInt(),
  duplicate: (json['duplicate'] as num?)?.toInt(),
  rejected: (json['rejected'] as num?)?.toInt(),
);

Map<String, dynamic> _$Meta11ToJson(Meta11 instance) => <String, dynamic>{
  'count': instance.count,
  'accepted': instance.accepted,
  'duplicate': instance.duplicate,
  'rejected': instance.rejected,
};
