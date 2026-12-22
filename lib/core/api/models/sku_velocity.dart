// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'sku_velocity_abc_class.dart';

part 'sku_velocity.g.dart';

@JsonSerializable()
class SkuVelocity {
  const SkuVelocity({
    required this.sku,
    required this.outflowQty,
    required this.movements,
    required this.abcClass,
    required this.sharePct,
  });

  factory SkuVelocity.fromJson(Map<String, Object?> json) =>
      _$SkuVelocityFromJson(json);

  final String sku;
  @JsonKey(name: 'outflow_qty')
  final int outflowQty;
  final int movements;
  @JsonKey(name: 'abc_class')
  final SkuVelocityAbcClass abcClass;
  @JsonKey(name: 'share_pct')
  final double sharePct;

  Map<String, Object?> toJson() => _$SkuVelocityToJson(this);
}
