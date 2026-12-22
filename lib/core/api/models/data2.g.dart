// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data2.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Data2 _$Data2FromJson(Map<String, dynamic> json) => Data2(
  index: (json['index'] as num).toInt(),
  idempotencyKey: json['idempotency_key'] as String,
  kind: json['kind'] as String,
  result: Result.fromJson(json['result'] as String),
  shipmentId: json['shipment_id'] as String?,
  problem: json['problem'] == null
      ? null
      : Problem.fromJson(json['problem'] as Map<String, dynamic>),
);

Map<String, dynamic> _$Data2ToJson(Data2 instance) => <String, dynamic>{
  'index': instance.index,
  'idempotency_key': instance.idempotencyKey,
  'kind': instance.kind,
  'shipment_id': instance.shipmentId,
  'result': instance.result,
  'problem': instance.problem,
};
