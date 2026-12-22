// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'resolve_warehouse_barcode_data.g.dart';

@JsonSerializable()
class ResolveWarehouseBarcodeData {
  const ResolveWarehouseBarcodeData({
    required this.barcode,
    required this.sku,
    required this.productLabel,
  });

  factory ResolveWarehouseBarcodeData.fromJson(Map<String, Object?> json) =>
      _$ResolveWarehouseBarcodeDataFromJson(json);

  final String barcode;
  final String sku;

  /// Nombre (SKU).
  @JsonKey(name: 'product_label')
  final String productLabel;

  Map<String, Object?> toJson() => _$ResolveWarehouseBarcodeDataToJson(this);
}
