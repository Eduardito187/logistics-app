// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_deliveries_shipment_id_carrier_handoff_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppDeliveriesShipmentIdCarrierHandoffRequestBody
_$AppDeliveriesShipmentIdCarrierHandoffRequestBodyFromJson(
  Map<String, dynamic> json,
) => AppDeliveriesShipmentIdCarrierHandoffRequestBody(
  carrierHubNodeId: json['carrier_hub_node_id'] as String,
  carrierId: json['carrier_id'] as String?,
  occurredAt: json['occurred_at'] == null
      ? null
      : DateTime.parse(json['occurred_at'] as String),
  lat: json['lat'] as num?,
  lng: json['lng'] as num?,
);

Map<String, dynamic> _$AppDeliveriesShipmentIdCarrierHandoffRequestBodyToJson(
  AppDeliveriesShipmentIdCarrierHandoffRequestBody instance,
) => <String, dynamic>{
  'carrier_hub_node_id': instance.carrierHubNodeId,
  'carrier_id': instance.carrierId,
  'occurred_at': instance.occurredAt?.toIso8601String(),
  'lat': instance.lat,
  'lng': instance.lng,
};
