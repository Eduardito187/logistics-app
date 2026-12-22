// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'bonded_line.g.dart';

@JsonSerializable()
class BondedLine {
  const BondedLine({
    required this.sku,
    required this.quantity,
    required this.unitCostCents,
    this.weightGrams,
  });

  factory BondedLine.fromJson(Map<String, Object?> json) =>
      _$BondedLineFromJson(json);

  final String sku;
  final int quantity;
  @JsonKey(name: 'unit_cost_cents')
  final int unitCostCents;

  /// Peso por ítem; base opcional del prorrateo de flete (landed cost).
  @JsonKey(name: 'weight_grams')
  final int? weightGrams;

  Map<String, Object?> toJson() => _$BondedLineToJson(this);
}
