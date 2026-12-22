// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_catalog_product_barcodes_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetCatalogProductBarcodesData _$SetCatalogProductBarcodesDataFromJson(
  Map<String, dynamic> json,
) => SetCatalogProductBarcodesData(
  canonicalSku: json['canonical_sku'] as String,
  barcodes: (json['barcodes'] as List<dynamic>)
      .map((e) => ProductBarcode.fromJson(e as Map<String, dynamic>))
      .toList(),
  name: json['name'] as String?,
);

Map<String, dynamic> _$SetCatalogProductBarcodesDataToJson(
  SetCatalogProductBarcodesData instance,
) => <String, dynamic>{
  'canonical_sku': instance.canonicalSku,
  'name': instance.name,
  'barcodes': instance.barcodes,
};
