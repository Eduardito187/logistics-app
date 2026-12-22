// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reserve_warehouse_pick_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReserveWarehousePickData _$ReserveWarehousePickDataFromJson(
  Map<String, dynamic> json,
) => ReserveWarehousePickData(
  locationId: json['location_id'] as String?,
  sku: json['sku'] as String?,
  productLabel: json['product_label'] as String?,
  quantity: (json['quantity'] as num?)?.toInt(),
  action: json['action'] as String?,
);

Map<String, dynamic> _$ReserveWarehousePickDataToJson(
  ReserveWarehousePickData instance,
) => <String, dynamic>{
  'location_id': instance.locationId,
  'sku': instance.sku,
  'product_label': instance.productLabel,
  'quantity': instance.quantity,
  'action': instance.action,
};
