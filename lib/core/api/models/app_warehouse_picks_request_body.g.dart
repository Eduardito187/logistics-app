// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_warehouse_picks_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppWarehousePicksRequestBody _$AppWarehousePicksRequestBodyFromJson(
  Map<String, dynamic> json,
) => AppWarehousePicksRequestBody(
  locationId: json['location_id'] as String,
  sku: json['sku'] as String,
  quantity: (json['quantity'] as num).toInt(),
);

Map<String, dynamic> _$AppWarehousePicksRequestBodyToJson(
  AppWarehousePicksRequestBody instance,
) => <String, dynamic>{
  'location_id': instance.locationId,
  'sku': instance.sku,
  'quantity': instance.quantity,
};
