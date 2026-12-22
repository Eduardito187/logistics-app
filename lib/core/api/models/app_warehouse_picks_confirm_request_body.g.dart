// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_warehouse_picks_confirm_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppWarehousePicksConfirmRequestBody
_$AppWarehousePicksConfirmRequestBodyFromJson(Map<String, dynamic> json) =>
    AppWarehousePicksConfirmRequestBody(
      locationId: json['location_id'] as String,
      sku: json['sku'] as String,
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$AppWarehousePicksConfirmRequestBodyToJson(
  AppWarehousePicksConfirmRequestBody instance,
) => <String, dynamic>{
  'location_id': instance.locationId,
  'sku': instance.sku,
  'quantity': instance.quantity,
};
