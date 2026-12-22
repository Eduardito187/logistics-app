// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'supply_line.g.dart';

@JsonSerializable()
class SupplyLine {
  const SupplyLine({required this.sku, required this.quantity});

  factory SupplyLine.fromJson(Map<String, Object?> json) =>
      _$SupplyLineFromJson(json);

  final String sku;
  final int quantity;

  Map<String, Object?> toJson() => _$SupplyLineToJson(this);
}
