// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'lines4.g.dart';

@JsonSerializable()
class Lines4 {
  const Lines4({
    this.unitId,
    this.sku,
    this.productName,
    this.productLabel,
    this.locationId,
    this.locationCode,
    this.quantity,
    this.picked,
    this.pickedAt,
    this.delivered,
  });

  factory Lines4.fromJson(Map<String, Object?> json) => _$Lines4FromJson(json);

  @JsonKey(name: 'unit_id')
  final String? unitId;
  final String? sku;
  @JsonKey(name: 'product_name')
  final String? productName;
  @JsonKey(name: 'product_label')
  final String? productLabel;
  @JsonKey(name: 'location_id')
  final String? locationId;
  @JsonKey(name: 'location_code')
  final String? locationCode;
  final int? quantity;
  final bool? picked;
  @JsonKey(name: 'picked_at')
  final DateTime? pickedAt;
  final bool? delivered;

  Map<String, Object?> toJson() => _$Lines4ToJson(this);
}
