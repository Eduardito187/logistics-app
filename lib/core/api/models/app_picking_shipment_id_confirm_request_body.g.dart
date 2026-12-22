// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_picking_shipment_id_confirm_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppPickingShipmentIdConfirmRequestBody
_$AppPickingShipmentIdConfirmRequestBodyFromJson(Map<String, dynamic> json) =>
    AppPickingShipmentIdConfirmRequestBody(
      unitId: json['unit_id'] as String?,
      barcode: json['barcode'] as String?,
      occurredAt: json['occurred_at'] == null
          ? null
          : DateTime.parse(json['occurred_at'] as String),
    );

Map<String, dynamic> _$AppPickingShipmentIdConfirmRequestBodyToJson(
  AppPickingShipmentIdConfirmRequestBody instance,
) => <String, dynamic>{
  'unit_id': instance.unitId,
  'barcode': instance.barcode,
  'occurred_at': instance.occurredAt?.toIso8601String(),
};
