// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lines.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Lines _$LinesFromJson(Map<String, dynamic> json) => Lines(
  sku: json['sku'] as String,
  quantity: (json['quantity'] as num).toInt(),
  unitCostCents: (json['unit_cost_cents'] as num).toInt(),
);

Map<String, dynamic> _$LinesToJson(Lines instance) => <String, dynamic>{
  'sku': instance.sku,
  'quantity': instance.quantity,
  'unit_cost_cents': instance.unitCostCents,
};
