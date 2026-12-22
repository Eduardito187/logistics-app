// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Delivery _$DeliveryFromJson(Map<String, dynamic> json) => Delivery(
  id: json['id'] as String,
  shipmentId: json['shipment_id'] as String,
  vehicleId: json['vehicle_id'] as String,
  status: DeliveryStatus.fromJson(json['status'] as String),
  reference: json['reference'] as String,
  scans: (json['scans'] as List<dynamic>)
      .map((e) => ScanEvent.fromJson(e as Map<String, dynamic>))
      .toList(),
  shortAddress: json['short_address'] as String?,
  unitsTotal: (json['units_total'] as num?)?.toInt(),
  unitIds: (json['unit_ids'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  unitsLoaded: (json['units_loaded'] as num?)?.toInt(),
  unitsDelivered: (json['units_delivered'] as num?)?.toInt(),
  orderReference: json['order_reference'] as String?,
  customerName: json['customer_name'] as String?,
  address: json['address'] as String?,
  podConfirmation: json['pod_confirmation'] as String?,
  podPhotoUrl: json['pod_photo_url'] as String?,
  podPhotoPath: json['pod_photo_path'] as String?,
  podPhotoPaths: (json['pod_photo_paths'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  evidence: (json['evidence'] as List<dynamic>?)
      ?.map((e) => DeliveryEvidenceFile.fromJson(e as Map<String, dynamic>))
      .toList(),
  storeDroppedAt: json['store_dropped_at'] == null
      ? null
      : DateTime.parse(json['store_dropped_at'] as String),
  storeDropNodeId: json['store_drop_node_id'] as String?,
  podPhotoPending: json['pod_photo_pending'] as bool?,
  failureReason: json['failure_reason'] as String?,
  failureResolution: json['failure_resolution'] == null
      ? null
      : FailureResolution.fromJson(json['failure_resolution'] as String),
  failureResolvedBy: json['failure_resolved_by'] as String?,
  failureResolutionTargetDate: json['failure_resolution_target_date'] == null
      ? null
      : DateTime.parse(json['failure_resolution_target_date'] as String),
  codAmountCents: (json['cod_amount_cents'] as num?)?.toInt(),
  codCurrency: json['cod_currency'] as String?,
  withShortage: json['with_shortage'] as bool?,
  shortageClosedAt: json['shortage_closed_at'] == null
      ? null
      : DateTime.parse(json['shortage_closed_at'] as String),
  shortageCloseReason: json['shortage_close_reason'] as String?,
  storeDropMissingUnits: (json['store_drop_missing_units'] as List<dynamic>?)
      ?.map((e) => StoreDropMissingUnit.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DeliveryToJson(Delivery instance) => <String, dynamic>{
  'short_address': instance.shortAddress,
  'units_total': instance.unitsTotal,
  'unit_ids': instance.unitIds,
  'units_loaded': instance.unitsLoaded,
  'units_delivered': instance.unitsDelivered,
  'id': instance.id,
  'shipment_id': instance.shipmentId,
  'vehicle_id': instance.vehicleId,
  'status': instance.status,
  'reference': instance.reference,
  'order_reference': instance.orderReference,
  'customer_name': instance.customerName,
  'address': instance.address,
  'pod_confirmation': instance.podConfirmation,
  'pod_photo_url': instance.podPhotoUrl,
  'pod_photo_path': instance.podPhotoPath,
  'pod_photo_paths': instance.podPhotoPaths,
  'evidence': instance.evidence,
  'store_dropped_at': instance.storeDroppedAt?.toIso8601String(),
  'store_drop_node_id': instance.storeDropNodeId,
  'pod_photo_pending': instance.podPhotoPending,
  'failure_reason': instance.failureReason,
  'failure_resolution': instance.failureResolution,
  'failure_resolved_by': instance.failureResolvedBy,
  'failure_resolution_target_date': instance.failureResolutionTargetDate
      ?.toIso8601String(),
  'cod_amount_cents': instance.codAmountCents,
  'cod_currency': instance.codCurrency,
  'scans': instance.scans,
  'with_shortage': instance.withShortage,
  'shortage_closed_at': instance.shortageClosedAt?.toIso8601String(),
  'shortage_close_reason': instance.shortageCloseReason,
  'store_drop_missing_units': instance.storeDropMissingUnits,
};
