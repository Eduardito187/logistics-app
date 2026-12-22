// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'lines.g.dart';

@JsonSerializable()
class Lines {
  const Lines({
    required this.sku,
    required this.quantity,
    required this.unitCostCents,
  });

  factory Lines.fromJson(Map<String, Object?> json) => _$LinesFromJson(json);

  final String sku;
  final int quantity;
  @JsonKey(name: 'unit_cost_cents')
  final int unitCostCents;

  Map<String, Object?> toJson() => _$LinesToJson(this);
}
