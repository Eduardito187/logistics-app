// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'supplier_ref.dart';

part 'set_catalog_product_supplier_data.g.dart';

@JsonSerializable()
class SetCatalogProductSupplierData {
  const SetCatalogProductSupplierData({
    required this.canonicalSku,
    required this.supplier,
    this.name,
  });

  factory SetCatalogProductSupplierData.fromJson(Map<String, Object?> json) =>
      _$SetCatalogProductSupplierDataFromJson(json);

  @JsonKey(name: 'canonical_sku')
  final String canonicalSku;
  final String? name;
  final SupplierRef supplier;

  Map<String, Object?> toJson() => _$SetCatalogProductSupplierDataToJson(this);
}
