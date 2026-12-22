// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'product_barcode.dart';

part 'set_catalog_product_barcodes_data.g.dart';

@JsonSerializable()
class SetCatalogProductBarcodesData {
  const SetCatalogProductBarcodesData({
    required this.canonicalSku,
    required this.barcodes,
    this.name,
  });

  factory SetCatalogProductBarcodesData.fromJson(Map<String, Object?> json) =>
      _$SetCatalogProductBarcodesDataFromJson(json);

  @JsonKey(name: 'canonical_sku')
  final String canonicalSku;
  final String? name;
  final List<ProductBarcode> barcodes;

  Map<String, Object?> toJson() => _$SetCatalogProductBarcodesDataToJson(this);
}
