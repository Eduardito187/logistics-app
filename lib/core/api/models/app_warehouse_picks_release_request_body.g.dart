// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_warehouse_picks_release_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppWarehousePicksReleaseRequestBody
_$AppWarehousePicksReleaseRequestBodyFromJson(Map<String, dynamic> json) =>
    AppWarehousePicksReleaseRequestBody(
      locationId: json['location_id'] as String,
      sku: json['sku'] as String,
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$AppWarehousePicksReleaseRequestBodyToJson(
  AppWarehousePicksReleaseRequestBody instance,
) => <String, dynamic>{
  'location_id': instance.locationId,
  'sku': instance.sku,
  'quantity': instance.quantity,
};
