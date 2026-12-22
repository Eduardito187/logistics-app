// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_warehouse_cycle_count_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppWarehouseCycleCountRequestBody _$AppWarehouseCycleCountRequestBodyFromJson(
  Map<String, dynamic> json,
) => AppWarehouseCycleCountRequestBody(
  locationId: json['location_id'] as String,
  sku: json['sku'] as String,
  countedQuantity: (json['counted_quantity'] as num).toInt(),
);

Map<String, dynamic> _$AppWarehouseCycleCountRequestBodyToJson(
  AppWarehouseCycleCountRequestBody instance,
) => <String, dynamic>{
  'location_id': instance.locationId,
  'sku': instance.sku,
  'counted_quantity': instance.countedQuantity,
};
