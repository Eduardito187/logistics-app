// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'set_catalog_product_priority_data.dart';

part 'put_integrations_catalog_products_sku_priority_response.g.dart';

@JsonSerializable()
class PutIntegrationsCatalogProductsSkuPriorityResponse {
  const PutIntegrationsCatalogProductsSkuPriorityResponse({required this.data});

  factory PutIntegrationsCatalogProductsSkuPriorityResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PutIntegrationsCatalogProductsSkuPriorityResponseFromJson(json);

  final SetCatalogProductPriorityData data;

  Map<String, Object?> toJson() =>
      _$PutIntegrationsCatalogProductsSkuPriorityResponseToJson(this);
}
