// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'product_barcode_pack_level.dart';

part 'product_barcode.g.dart';

@JsonSerializable()
class ProductBarcode {
  const ProductBarcode({required this.gtin, required this.packLevel, this.sku});

  factory ProductBarcode.fromJson(Map<String, Object?> json) =>
      _$ProductBarcodeFromJson(json);

  /// Digits only; 8, 12, 13 or 14 with a valid GS1 check digit.
  final String gtin;
  @JsonKey(name: 'pack_level')
  final ProductBarcodePackLevel packLevel;

  /// Null means the product canonical SKU.
  final String? sku;

  Map<String, Object?> toJson() => _$ProductBarcodeToJson(this);
}
