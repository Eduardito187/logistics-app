// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'shipment_itinerary_leg_control_point.dart';
import 'shipment_itinerary_leg_haulage_mode.dart';
import 'shipment_itinerary_leg_status.dart';

part 'shipment_itinerary_leg.g.dart';

/// Un tramo del itinerario multi-tramo de un envío (OLA VII), con su punto de control y nombres resueltos (nunca UUID). Los extremos de cliente muestran "Customer address".
@JsonSerializable()
class ShipmentItineraryLeg {
  const ShipmentItineraryLeg({
    required this.seq,
    required this.haulageMode,
    required this.status,
    required this.controlPoint,
    required this.controlPointLabel,
    this.fromNodeName,
    this.toNodeName,
    this.fromDepartment,
    this.toDepartment,
    this.carrierName,
    this.departedAt,
    this.arrivedAt,
  });

  factory ShipmentItineraryLeg.fromJson(Map<String, Object?> json) =>
      _$ShipmentItineraryLegFromJson(json);

  final int seq;
  @JsonKey(name: 'haulage_mode')
  final ShipmentItineraryLegHaulageMode haulageMode;
  final ShipmentItineraryLegStatus status;
  @JsonKey(name: 'from_node_name')
  final String? fromNodeName;
  @JsonKey(name: 'to_node_name')
  final String? toNodeName;
  @JsonKey(name: 'from_department')
  final String? fromDepartment;
  @JsonKey(name: 'to_department')
  final String? toDepartment;

  /// Solo third_party
  @JsonKey(name: 'carrier_name')
  final String? carrierName;
  @JsonKey(name: 'control_point')
  final ShipmentItineraryLegControlPoint controlPoint;
  @JsonKey(name: 'control_point_label')
  final String controlPointLabel;
  @JsonKey(name: 'departed_at')
  final DateTime? departedAt;
  @JsonKey(name: 'arrived_at')
  final DateTime? arrivedAt;

  Map<String, Object?> toJson() => _$ShipmentItineraryLegToJson(this);
}
