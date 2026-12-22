// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'po_line.g.dart';

@JsonSerializable()
class PoLine {
  const PoLine({
    this.sku,
    this.quantity,
    this.unitCostCents,
    this.receivedQuantity,
    this.outstanding,
  });

  factory PoLine.fromJson(Map<String, Object?> json) => _$PoLineFromJson(json);

  final String? sku;
  final int? quantity;
  @JsonKey(name: 'unit_cost_cents')
  final int? unitCostCents;
  @JsonKey(name: 'received_quantity')
  final int? receivedQuantity;
  final int? outstanding;

  Map<String, Object?> toJson() => _$PoLineToJson(this);
}
