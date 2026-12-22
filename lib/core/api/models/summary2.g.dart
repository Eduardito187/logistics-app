// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'summary2.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Summary2 _$Summary2FromJson(Map<String, dynamic> json) => Summary2(
  total: (json['total'] as num?)?.toInt(),
  picked: (json['picked'] as num?)?.toInt(),
  pendingPick: (json['pending_pick'] as num?)?.toInt(),
  delivered: (json['delivered'] as num?)?.toInt(),
  pendingDelivery: (json['pending_delivery'] as num?)?.toInt(),
);

Map<String, dynamic> _$Summary2ToJson(Summary2 instance) => <String, dynamic>{
  'total': instance.total,
  'picked': instance.picked,
  'pending_pick': instance.pendingPick,
  'delivered': instance.delivered,
  'pending_delivery': instance.pendingDelivery,
};
