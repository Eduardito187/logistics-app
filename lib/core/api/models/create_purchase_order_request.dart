// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'lines.dart';

part 'create_purchase_order_request.g.dart';

@JsonSerializable()
class CreatePurchaseOrderRequest {
  const CreatePurchaseOrderRequest({
    required this.supplierId,
    required this.currency,
    required this.incoterm,
    required this.lines,
    this.isImport = false,
  });

  factory CreatePurchaseOrderRequest.fromJson(Map<String, Object?> json) =>
      _$CreatePurchaseOrderRequestFromJson(json);

  @JsonKey(name: 'supplier_id')
  final String supplierId;
  final String currency;
  final String incoterm;

  /// Import order: its receipt does NOT create stock directly; goods go through the bonded warehouse and stock is created on nationalization.
  @JsonKey(name: 'is_import')
  final bool isImport;
  final List<Lines> lines;

  Map<String, Object?> toJson() => _$CreatePurchaseOrderRequestToJson(this);
}
