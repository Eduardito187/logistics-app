// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_catalog_product_priority_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetCatalogProductPriorityData _$SetCatalogProductPriorityDataFromJson(
  Map<String, dynamic> json,
) => SetCatalogProductPriorityData(
  canonicalSku: json['canonical_sku'] as String,
  priority: ProductPriority.fromJson(json['priority'] as String),
  name: json['name'] as String?,
);

Map<String, dynamic> _$SetCatalogProductPriorityDataToJson(
  SetCatalogProductPriorityData instance,
) => <String, dynamic>{
  'canonical_sku': instance.canonicalSku,
  'name': instance.name,
  'priority': instance.priority,
};
