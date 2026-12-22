// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'manual_lines.g.dart';

@JsonSerializable()
class ManualLines {
  const ManualLines({
    required this.productName,
    required this.sku,
    this.affectedQuantity,
    this.unitPriceCents,
  });

  factory ManualLines.fromJson(Map<String, Object?> json) =>
      _$ManualLinesFromJson(json);

  @JsonKey(name: 'product_name')
  final String productName;
  final String sku;
  @JsonKey(name: 'affected_quantity')
  final int? affectedQuantity;
  @JsonKey(name: 'unit_price_cents')
  final int? unitPriceCents;

  Map<String, Object?> toJson() => _$ManualLinesToJson(this);
}
