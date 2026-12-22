// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'product_priority.dart';

part 'set_catalog_product_priority_data.g.dart';

@JsonSerializable()
class SetCatalogProductPriorityData {
  const SetCatalogProductPriorityData({
    required this.canonicalSku,
    required this.priority,
    this.name,
  });

  factory SetCatalogProductPriorityData.fromJson(Map<String, Object?> json) =>
      _$SetCatalogProductPriorityDataFromJson(json);

  @JsonKey(name: 'canonical_sku')
  final String canonicalSku;
  final String? name;
  final ProductPriority priority;

  Map<String, Object?> toJson() => _$SetCatalogProductPriorityDataToJson(this);
}
