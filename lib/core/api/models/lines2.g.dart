// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lines2.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Lines2 _$Lines2FromJson(Map<String, dynamic> json) => Lines2(
  sku: json['sku'] as String,
  quantity: (json['quantity'] as num).toInt(),
  unitCostCents: (json['unit_cost_cents'] as num).toInt(),
);

Map<String, dynamic> _$Lines2ToJson(Lines2 instance) => <String, dynamic>{
  'sku': instance.sku,
  'quantity': instance.quantity,
  'unit_cost_cents': instance.unitCostCents,
};
