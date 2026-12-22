// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'carrier_trip_arrived_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CarrierTripArrivedRequest _$CarrierTripArrivedRequestFromJson(
  Map<String, dynamic> json,
) => CarrierTripArrivedRequest(
  destinationMunicipality: json['destination_municipality'] as String?,
  arrivedAt: json['arrived_at'] == null
      ? null
      : DateTime.parse(json['arrived_at'] as String),
);

Map<String, dynamic> _$CarrierTripArrivedRequestToJson(
  CarrierTripArrivedRequest instance,
) => <String, dynamic>{
  'destination_municipality': instance.destinationMunicipality,
  'arrived_at': instance.arrivedAt?.toIso8601String(),
};
