// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_app_picking_shipment_id_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostAppPickingShipmentIdResponse _$PostAppPickingShipmentIdResponseFromJson(
  Map<String, dynamic> json,
) => PostAppPickingShipmentIdResponse(
  data: json['data'] == null
      ? null
      : PickWorklist.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PostAppPickingShipmentIdResponseToJson(
  PostAppPickingShipmentIdResponse instance,
) => <String, dynamic>{'data': instance.data};
