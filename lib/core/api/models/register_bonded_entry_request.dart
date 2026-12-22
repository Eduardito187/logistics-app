// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'bonded_line.dart';
import 'customs_document.dart';

part 'register_bonded_entry_request.g.dart';

@JsonSerializable()
class RegisterBondedEntryRequest {
  const RegisterBondedEntryRequest({
    required this.bondedNodeId,
    required this.destinationWarehouseId,
    required this.currency,
    required this.deadline,
    required this.lines,
    this.incoterm,
    this.supplierId,
    this.purchaseOrderNumber,
    this.purchaseOrderId,
    this.freightCents,
    this.insuranceCents,
    this.clearanceCents,
    this.storageCents,
    this.documents,
  });

  factory RegisterBondedEntryRequest.fromJson(Map<String, Object?> json) =>
      _$RegisterBondedEntryRequestFromJson(json);

  @JsonKey(name: 'bonded_node_id')
  final String bondedNodeId;
  @JsonKey(name: 'destination_warehouse_id')
  final String destinationWarehouseId;
  final String currency;
  final DateTime deadline;
  final String? incoterm;
  @JsonKey(name: 'supplier_id')
  final String? supplierId;
  @JsonKey(name: 'purchase_order_number')
  final String? purchaseOrderNumber;

  /// Vínculo explícito a la OC de importación de procurement.
  @JsonKey(name: 'purchase_order_id')
  final String? purchaseOrderId;

  /// Flete internacional (landed cost).
  @JsonKey(name: 'freight_cents')
  final int? freightCents;

  /// Seguro (landed cost).
  @JsonKey(name: 'insurance_cents')
  final int? insuranceCents;

  /// Gastos de despacho aduanero (landed cost).
  @JsonKey(name: 'clearance_cents')
  final int? clearanceCents;

  /// Almacenaje (landed cost).
  @JsonKey(name: 'storage_cents')
  final int? storageCents;
  final List<BondedLine> lines;
  final List<CustomsDocument>? documents;

  Map<String, Object?> toJson() => _$RegisterBondedEntryRequestToJson(this);
}
