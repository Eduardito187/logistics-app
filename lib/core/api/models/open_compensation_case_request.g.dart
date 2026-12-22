// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_compensation_case_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OpenCompensationCaseRequest _$OpenCompensationCaseRequestFromJson(
  Map<String, dynamic> json,
) => OpenCompensationCaseRequest(
  trigger: OpenCompensationCaseRequestTrigger.fromJson(
    json['trigger'] as String,
  ),
  scope: OpenCompensationCaseRequestScope.fromJson(json['scope'] as String),
  shipmentId: json['shipment_id'] as String?,
  orderReference: json['order_reference'] as String?,
  sourceEventId: json['source_event_id'] as String?,
  idempotencyKey: json['idempotency_key'] as String?,
  affectedSkus: (json['affected_skus'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  manualBaseCents: (json['manual_base_cents'] as num?)?.toInt(),
  manualLines: (json['manual_lines'] as List<dynamic>?)
      ?.map((e) => ManualLines.fromJson(e as Map<String, dynamic>))
      .toList(),
  proposedBy: json['proposed_by'] as String?,
  ownership: json['ownership'] as String?,
  driverId: json['driver_id'] as String?,
  vehicleId: json['vehicle_id'] as String?,
  originNodeId: json['origin_node_id'] as String?,
);

Map<String, dynamic> _$OpenCompensationCaseRequestToJson(
  OpenCompensationCaseRequest instance,
) => <String, dynamic>{
  'trigger': instance.trigger,
  'scope': instance.scope,
  'shipment_id': instance.shipmentId,
  'order_reference': instance.orderReference,
  'source_event_id': instance.sourceEventId,
  'idempotency_key': instance.idempotencyKey,
  'affected_skus': instance.affectedSkus,
  'manual_base_cents': instance.manualBaseCents,
  'manual_lines': instance.manualLines,
  'proposed_by': instance.proposedBy,
  'ownership': instance.ownership,
  'driver_id': instance.driverId,
  'vehicle_id': instance.vehicleId,
  'origin_node_id': instance.originNodeId,
};
