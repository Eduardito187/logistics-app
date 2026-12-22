// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pick_worklist.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PickWorklist _$PickWorklistFromJson(Map<String, dynamic> json) => PickWorklist(
  id: json['id'] as String?,
  shipmentId: json['shipment_id'] as String?,
  nodeId: json['node_id'] as String?,
  status: json['status'] == null
      ? null
      : PickWorklistStatus.fromJson(json['status'] as String),
  openedAt: json['opened_at'] == null
      ? null
      : DateTime.parse(json['opened_at'] as String),
  closedAt: json['closed_at'] == null
      ? null
      : DateTime.parse(json['closed_at'] as String),
  summary: json['summary'] == null
      ? null
      : Summary2.fromJson(json['summary'] as Map<String, dynamic>),
  lines: (json['lines'] as List<dynamic>?)
      ?.map((e) => Lines4.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PickWorklistToJson(PickWorklist instance) =>
    <String, dynamic>{
      'id': instance.id,
      'shipment_id': instance.shipmentId,
      'node_id': instance.nodeId,
      'status': instance.status,
      'opened_at': instance.openedAt?.toIso8601String(),
      'closed_at': instance.closedAt?.toIso8601String(),
      'summary': instance.summary,
      'lines': instance.lines,
    };
