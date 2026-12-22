// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'integrations_catalog_products_sku_priority_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IntegrationsCatalogProductsSkuPriorityRequestBody
_$IntegrationsCatalogProductsSkuPriorityRequestBodyFromJson(
  Map<String, dynamic> json,
) => IntegrationsCatalogProductsSkuPriorityRequestBody(
  priority: ProductPriority.fromJson(json['priority'] as String),
);

Map<String, dynamic> _$IntegrationsCatalogProductsSkuPriorityRequestBodyToJson(
  IntegrationsCatalogProductsSkuPriorityRequestBody instance,
) => <String, dynamic>{'priority': instance.priority};
