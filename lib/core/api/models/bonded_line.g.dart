// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bonded_line.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BondedLine _$BondedLineFromJson(Map<String, dynamic> json) => BondedLine(
  sku: json['sku'] as String,
  quantity: (json['quantity'] as num).toInt(),
  unitCostCents: (json['unit_cost_cents'] as num).toInt(),
  weightGrams: (json['weight_grams'] as num?)?.toInt(),
);

Map<String, dynamic> _$BondedLineToJson(BondedLine instance) =>
    <String, dynamic>{
      'sku': instance.sku,
      'quantity': instance.quantity,
      'unit_cost_cents': instance.unitCostCents,
      'weight_grams': instance.weightGrams,
    };
