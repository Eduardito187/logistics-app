// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_shipments_shipment_service_level_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppShipmentsShipmentServiceLevelRequestBody
_$AppShipmentsShipmentServiceLevelRequestBodyFromJson(
  Map<String, dynamic> json,
) => AppShipmentsShipmentServiceLevelRequestBody(
  serviceLevel: ServiceLevel.fromJson(json['service_level'] as String),
  slaMinutes: (json['sla_minutes'] as num?)?.toInt(),
);

Map<String, dynamic> _$AppShipmentsShipmentServiceLevelRequestBodyToJson(
  AppShipmentsShipmentServiceLevelRequestBody instance,
) => <String, dynamic>{
  'service_level': instance.serviceLevel,
  'sla_minutes': instance.slaMinutes,
};
