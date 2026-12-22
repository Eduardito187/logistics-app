// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_warehouse_put_away_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppWarehousePutAwayRequestBody _$AppWarehousePutAwayRequestBodyFromJson(
  Map<String, dynamic> json,
) => AppWarehousePutAwayRequestBody(
  barcode: json['barcode'] as String,
  nodeId: json['node_id'] as String,
  locationId: json['location_id'] as String,
  quantity: (json['quantity'] as num).toInt(),
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$AppWarehousePutAwayRequestBodyToJson(
  AppWarehousePutAwayRequestBody instance,
) => <String, dynamic>{
  'barcode': instance.barcode,
  'node_id': instance.nodeId,
  'location_id': instance.locationId,
  'quantity': instance.quantity,
  'reason': instance.reason,
};
