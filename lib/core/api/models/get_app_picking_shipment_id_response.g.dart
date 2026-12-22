// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_app_picking_shipment_id_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAppPickingShipmentIdResponse _$GetAppPickingShipmentIdResponseFromJson(
  Map<String, dynamic> json,
) => GetAppPickingShipmentIdResponse(
  data: json['data'] == null
      ? null
      : PickWorklist.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetAppPickingShipmentIdResponseToJson(
  GetAppPickingShipmentIdResponse instance,
) => <String, dynamic>{'data': instance.data};
