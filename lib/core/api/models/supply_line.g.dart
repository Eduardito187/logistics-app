// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supply_line.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplyLine _$SupplyLineFromJson(Map<String, dynamic> json) => SupplyLine(
  sku: json['sku'] as String,
  quantity: (json['quantity'] as num).toInt(),
);

Map<String, dynamic> _$SupplyLineToJson(SupplyLine instance) =>
    <String, dynamic>{'sku': instance.sku, 'quantity': instance.quantity};
