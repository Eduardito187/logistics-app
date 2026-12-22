// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'po_line.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PoLine _$PoLineFromJson(Map<String, dynamic> json) => PoLine(
  sku: json['sku'] as String?,
  quantity: (json['quantity'] as num?)?.toInt(),
  unitCostCents: (json['unit_cost_cents'] as num?)?.toInt(),
  receivedQuantity: (json['received_quantity'] as num?)?.toInt(),
  outstanding: (json['outstanding'] as num?)?.toInt(),
);

Map<String, dynamic> _$PoLineToJson(PoLine instance) => <String, dynamic>{
  'sku': instance.sku,
  'quantity': instance.quantity,
  'unit_cost_cents': instance.unitCostCents,
  'received_quantity': instance.receivedQuantity,
  'outstanding': instance.outstanding,
};
