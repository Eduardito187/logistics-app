// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bonded_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BondedEntry _$BondedEntryFromJson(Map<String, dynamic> json) => BondedEntry(
  id: json['id'] as String,
  reference: json['reference'] as String,
  bondedNodeId: json['bonded_node_id'] as String,
  destinationWarehouseId: json['destination_warehouse_id'] as String,
  currency: json['currency'] as String,
  incoterm: json['incoterm'] as String?,
  supplierId: json['supplier_id'] as String?,
  purchaseOrderNumber: json['purchase_order_number'] as String?,
  regime: json['regime'] == null
      ? null
      : BondedEntryRegime.fromJson(json['regime'] as String),
  duiNumber: json['dui_number'] as String?,
  customsOffice: json['customs_office'] as String?,
  countryOfOrigin: json['country_of_origin'] as String?,
  foreignSupplierName: json['foreign_supplier_name'] as String?,
  deadline: DateTime.parse(json['deadline'] as String),
  status: BondedEntryStatus.fromJson(json['status'] as String),
  daysToDeadline: (json['days_to_deadline'] as num).toInt(),
  overdue: json['overdue'] as bool,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => BondedLine.fromJson(e as Map<String, dynamic>))
      .toList(),
  documents: (json['documents'] as List<dynamic>)
      .map((e) => CustomsDocument.fromJson(e as Map<String, dynamic>))
      .toList(),
  valuation: CustomsValuation.fromJson(
    json['valuation'] as Map<String, dynamic>,
  ),
  exchangeRate: json['exchange_rate'] == null
      ? null
      : CustomsExchangeRate.fromJson(
          json['exchange_rate'] as Map<String, dynamic>,
        ),
  duiReferences: (json['dui_references'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  nationalizedQuantities: Map<String, int>.from(
    json['nationalized_quantities'] as Map,
  ),
  rejectedQuantities: Map<String, int>.from(json['rejected_quantities'] as Map),
  remainingQuantities: Map<String, int>.from(
    json['remaining_quantities'] as Map,
  ),
);

Map<String, dynamic> _$BondedEntryToJson(BondedEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reference': instance.reference,
      'bonded_node_id': instance.bondedNodeId,
      'destination_warehouse_id': instance.destinationWarehouseId,
      'currency': instance.currency,
      'incoterm': instance.incoterm,
      'supplier_id': instance.supplierId,
      'purchase_order_number': instance.purchaseOrderNumber,
      'regime': instance.regime,
      'dui_number': instance.duiNumber,
      'customs_office': instance.customsOffice,
      'country_of_origin': instance.countryOfOrigin,
      'foreign_supplier_name': instance.foreignSupplierName,
      'deadline': instance.deadline.toIso8601String(),
      'status': instance.status,
      'days_to_deadline': instance.daysToDeadline,
      'overdue': instance.overdue,
      'lines': instance.lines,
      'documents': instance.documents,
      'valuation': instance.valuation,
      'exchange_rate': instance.exchangeRate,
      'dui_references': instance.duiReferences,
      'nationalized_quantities': instance.nationalizedQuantities,
      'rejected_quantities': instance.rejectedQuantities,
      'remaining_quantities': instance.remainingQuantities,
    };
