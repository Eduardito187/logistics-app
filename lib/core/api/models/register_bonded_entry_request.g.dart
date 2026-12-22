// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_bonded_entry_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterBondedEntryRequest _$RegisterBondedEntryRequestFromJson(
  Map<String, dynamic> json,
) => RegisterBondedEntryRequest(
  bondedNodeId: json['bonded_node_id'] as String,
  destinationWarehouseId: json['destination_warehouse_id'] as String,
  currency: json['currency'] as String,
  deadline: DateTime.parse(json['deadline'] as String),
  lines: (json['lines'] as List<dynamic>)
      .map((e) => BondedLine.fromJson(e as Map<String, dynamic>))
      .toList(),
  incoterm: json['incoterm'] as String?,
  supplierId: json['supplier_id'] as String?,
  purchaseOrderNumber: json['purchase_order_number'] as String?,
  purchaseOrderId: json['purchase_order_id'] as String?,
  freightCents: (json['freight_cents'] as num?)?.toInt(),
  insuranceCents: (json['insurance_cents'] as num?)?.toInt(),
  clearanceCents: (json['clearance_cents'] as num?)?.toInt(),
  storageCents: (json['storage_cents'] as num?)?.toInt(),
  documents: (json['documents'] as List<dynamic>?)
      ?.map((e) => CustomsDocument.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RegisterBondedEntryRequestToJson(
  RegisterBondedEntryRequest instance,
) => <String, dynamic>{
  'bonded_node_id': instance.bondedNodeId,
  'destination_warehouse_id': instance.destinationWarehouseId,
  'currency': instance.currency,
  'deadline': instance.deadline.toIso8601String(),
  'incoterm': instance.incoterm,
  'supplier_id': instance.supplierId,
  'purchase_order_number': instance.purchaseOrderNumber,
  'purchase_order_id': instance.purchaseOrderId,
  'freight_cents': instance.freightCents,
  'insurance_cents': instance.insuranceCents,
  'clearance_cents': instance.clearanceCents,
  'storage_cents': instance.storageCents,
  'lines': instance.lines,
  'documents': instance.documents,
};
