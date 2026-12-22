// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'set_catalog_product_barcodes_data.dart';

part 'put_integrations_catalog_products_sku_barcodes_response.g.dart';

@JsonSerializable()
class PutIntegrationsCatalogProductsSkuBarcodesResponse {
  const PutIntegrationsCatalogProductsSkuBarcodesResponse({required this.data});

  factory PutIntegrationsCatalogProductsSkuBarcodesResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PutIntegrationsCatalogProductsSkuBarcodesResponseFromJson(json);

  final SetCatalogProductBarcodesData data;

  Map<String, Object?> toJson() =>
      _$PutIntegrationsCatalogProductsSkuBarcodesResponseToJson(this);
}
