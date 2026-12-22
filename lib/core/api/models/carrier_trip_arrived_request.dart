// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'carrier_trip_arrived_request.g.dart';

/// Llegada del viaje tercerizado a la ciudad destino. Sin arrived_at se usa la hora actual.
@JsonSerializable()
class CarrierTripArrivedRequest {
  const CarrierTripArrivedRequest({
    this.destinationMunicipality,
    this.arrivedAt,
  });

  factory CarrierTripArrivedRequest.fromJson(Map<String, Object?> json) =>
      _$CarrierTripArrivedRequestFromJson(json);

  @JsonKey(name: 'destination_municipality')
  final String? destinationMunicipality;
  @JsonKey(name: 'arrived_at')
  final DateTime? arrivedAt;

  Map<String, Object?> toJson() => _$CarrierTripArrivedRequestToJson(this);
}
