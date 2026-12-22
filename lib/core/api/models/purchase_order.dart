// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'po_line.dart';
import 'purchase_order_status.dart';

part 'purchase_order.g.dart';

@JsonSerializable()
class PurchaseOrder {
  const PurchaseOrder({
    this.id,
    this.number,
    this.supplierId,
    this.currency,
    this.incoterm,
    this.status,
    this.lines,
  });

  factory PurchaseOrder.fromJson(Map<String, Object?> json) =>
      _$PurchaseOrderFromJson(json);

  final String? id;
  final String? number;
  @JsonKey(name: 'supplier_id')
  final String? supplierId;
  final String? currency;
  final String? incoterm;
  final PurchaseOrderStatus? status;
  final List<PoLine>? lines;

  Map<String, Object?> toJson() => _$PurchaseOrderToJson(this);
}
