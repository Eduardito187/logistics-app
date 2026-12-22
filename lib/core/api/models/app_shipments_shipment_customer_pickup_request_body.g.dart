// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_shipments_shipment_customer_pickup_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppShipmentsShipmentCustomerPickupRequestBody
_$AppShipmentsShipmentCustomerPickupRequestBodyFromJson(
  Map<String, dynamic> json,
) => AppShipmentsShipmentCustomerPickupRequestBody(
  proofKind: ProofKind.fromJson(json['proof_kind'] as String),
  capturedBy: json['captured_by'] as String,
  proofReference: json['proof_reference'] as String?,
  hasPhoto: json['has_photo'] as bool?,
  occurredAt: json['occurred_at'] == null
      ? null
      : DateTime.parse(json['occurred_at'] as String),
);

Map<String, dynamic> _$AppShipmentsShipmentCustomerPickupRequestBodyToJson(
  AppShipmentsShipmentCustomerPickupRequestBody instance,
) => <String, dynamic>{
  'proof_kind': instance.proofKind,
  'proof_reference': instance.proofReference,
  'has_photo': instance.hasPhoto,
  'captured_by': instance.capturedBy,
  'occurred_at': instance.occurredAt?.toIso8601String(),
};
