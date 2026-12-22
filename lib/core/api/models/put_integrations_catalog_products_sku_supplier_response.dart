// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'set_catalog_product_supplier_data.dart';

part 'put_integrations_catalog_products_sku_supplier_response.g.dart';

@JsonSerializable()
class PutIntegrationsCatalogProductsSkuSupplierResponse {
  const PutIntegrationsCatalogProductsSkuSupplierResponse({required this.data});

  factory PutIntegrationsCatalogProductsSkuSupplierResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PutIntegrationsCatalogProductsSkuSupplierResponseFromJson(json);

  final SetCatalogProductSupplierData data;

  Map<String, Object?> toJson() =>
      _$PutIntegrationsCatalogProductsSkuSupplierResponseToJson(this);
}
