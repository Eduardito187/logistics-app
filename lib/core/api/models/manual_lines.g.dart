// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manual_lines.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ManualLines _$ManualLinesFromJson(Map<String, dynamic> json) => ManualLines(
  productName: json['product_name'] as String,
  sku: json['sku'] as String,
  affectedQuantity: (json['affected_quantity'] as num?)?.toInt(),
  unitPriceCents: (json['unit_price_cents'] as num?)?.toInt(),
);

Map<String, dynamic> _$ManualLinesToJson(ManualLines instance) =>
    <String, dynamic>{
      'product_name': instance.productName,
      'sku': instance.sku,
      'affected_quantity': instance.affectedQuantity,
      'unit_price_cents': instance.unitPriceCents,
    };
