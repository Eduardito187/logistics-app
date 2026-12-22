// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'product_priority.dart';

part 'integrations_catalog_products_sku_priority_request_body.g.dart';

@JsonSerializable()
class IntegrationsCatalogProductsSkuPriorityRequestBody {
  const IntegrationsCatalogProductsSkuPriorityRequestBody({
    required this.priority,
  });

  factory IntegrationsCatalogProductsSkuPriorityRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$IntegrationsCatalogProductsSkuPriorityRequestBodyFromJson(json);

  final ProductPriority priority;

  Map<String, Object?> toJson() =>
      _$IntegrationsCatalogProductsSkuPriorityRequestBodyToJson(this);
}
