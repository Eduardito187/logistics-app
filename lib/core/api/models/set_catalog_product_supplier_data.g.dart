// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_catalog_product_supplier_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetCatalogProductSupplierData _$SetCatalogProductSupplierDataFromJson(
  Map<String, dynamic> json,
) => SetCatalogProductSupplierData(
  canonicalSku: json['canonical_sku'] as String,
  supplier: SupplierRef.fromJson(json['supplier'] as Map<String, dynamic>),
  name: json['name'] as String?,
);

Map<String, dynamic> _$SetCatalogProductSupplierDataToJson(
  SetCatalogProductSupplierData instance,
) => <String, dynamic>{
  'canonical_sku': instance.canonicalSku,
  'name': instance.name,
  'supplier': instance.supplier,
};
