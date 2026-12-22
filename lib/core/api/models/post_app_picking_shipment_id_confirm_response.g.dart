// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_app_picking_shipment_id_confirm_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostAppPickingShipmentIdConfirmResponse
_$PostAppPickingShipmentIdConfirmResponseFromJson(Map<String, dynamic> json) =>
    PostAppPickingShipmentIdConfirmResponse(
      data: json['data'] == null
          ? null
          : PickWorklist.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PostAppPickingShipmentIdConfirmResponseToJson(
  PostAppPickingShipmentIdConfirmResponse instance,
) => <String, dynamic>{'data': instance.data};
