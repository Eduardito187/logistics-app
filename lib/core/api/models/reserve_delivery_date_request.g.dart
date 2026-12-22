// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reserve_delivery_date_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReserveDeliveryDateRequest _$ReserveDeliveryDateRequestFromJson(
  Map<String, dynamic> json,
) => ReserveDeliveryDateRequest(
  shipmentId: json['shipment_id'] as String,
  date: DateTime.parse(json['date'] as String),
  preference: json['preference'] == null
      ? null
      : Preference.fromJson(json['preference'] as Map<String, dynamic>),
  serviceLevel: json['service_level'] as String?,
);

Map<String, dynamic> _$ReserveDeliveryDateRequestToJson(
  ReserveDeliveryDateRequest instance,
) => <String, dynamic>{
  'shipment_id': instance.shipmentId,
  'date': instance.date.toIso8601String(),
  'preference': instance.preference,
  'service_level': instance.serviceLevel,
};
