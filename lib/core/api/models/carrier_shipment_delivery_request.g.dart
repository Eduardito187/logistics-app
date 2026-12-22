// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'carrier_shipment_delivery_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CarrierShipmentDeliveryRequest _$CarrierShipmentDeliveryRequestFromJson(
  Map<String, dynamic> json,
) => CarrierShipmentDeliveryRequest(
  photoUrl: json['photo_url'] as String?,
  evidenceId: json['evidence_id'] as String?,
  deliveredAt: json['delivered_at'] == null
      ? null
      : DateTime.parse(json['delivered_at'] as String),
);

Map<String, dynamic> _$CarrierShipmentDeliveryRequestToJson(
  CarrierShipmentDeliveryRequest instance,
) => <String, dynamic>{
  'photo_url': instance.photoUrl,
  'evidence_id': instance.evidenceId,
  'delivered_at': instance.deliveredAt?.toIso8601String(),
};
