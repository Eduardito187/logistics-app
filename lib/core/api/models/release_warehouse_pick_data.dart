// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'release_warehouse_pick_data.g.dart';

@JsonSerializable()
class ReleaseWarehousePickData {
  const ReleaseWarehousePickData({
    this.locationId,
    this.sku,
    this.productLabel,
    this.quantity,
    this.action,
  });

  factory ReleaseWarehousePickData.fromJson(Map<String, Object?> json) =>
      _$ReleaseWarehousePickDataFromJson(json);

  @JsonKey(name: 'location_id')
  final String? locationId;
  final String? sku;
  @JsonKey(name: 'product_label')
  final String? productLabel;
  final int? quantity;
  final String? action;

  Map<String, Object?> toJson() => _$ReleaseWarehousePickDataToJson(this);
}
