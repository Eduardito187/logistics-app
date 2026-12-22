// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_deliveries_shipment_id_resolve_failure_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppDeliveriesShipmentIdResolveFailureRequestBody
_$AppDeliveriesShipmentIdResolveFailureRequestBodyFromJson(
  Map<String, dynamic> json,
) => AppDeliveriesShipmentIdResolveFailureRequestBody(
  resolution: FailureResolution.fromJson(json['resolution'] as String),
  targetDate: json['target_date'] == null
      ? null
      : DateTime.parse(json['target_date'] as String),
);

Map<String, dynamic> _$AppDeliveriesShipmentIdResolveFailureRequestBodyToJson(
  AppDeliveriesShipmentIdResolveFailureRequestBody instance,
) => <String, dynamic>{
  'resolution': instance.resolution,
  'target_date': instance.targetDate?.toIso8601String(),
};
