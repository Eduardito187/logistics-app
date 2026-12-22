// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipment_itinerary_leg.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShipmentItineraryLeg _$ShipmentItineraryLegFromJson(
  Map<String, dynamic> json,
) => ShipmentItineraryLeg(
  seq: (json['seq'] as num).toInt(),
  haulageMode: ShipmentItineraryLegHaulageMode.fromJson(
    json['haulage_mode'] as String,
  ),
  status: ShipmentItineraryLegStatus.fromJson(json['status'] as String),
  controlPoint: ShipmentItineraryLegControlPoint.fromJson(
    json['control_point'] as String,
  ),
  controlPointLabel: json['control_point_label'] as String,
  fromNodeName: json['from_node_name'] as String?,
  toNodeName: json['to_node_name'] as String?,
  fromDepartment: json['from_department'] as String?,
  toDepartment: json['to_department'] as String?,
  carrierName: json['carrier_name'] as String?,
  departedAt: json['departed_at'] == null
      ? null
      : DateTime.parse(json['departed_at'] as String),
  arrivedAt: json['arrived_at'] == null
      ? null
      : DateTime.parse(json['arrived_at'] as String),
);

Map<String, dynamic> _$ShipmentItineraryLegToJson(
  ShipmentItineraryLeg instance,
) => <String, dynamic>{
  'seq': instance.seq,
  'haulage_mode': instance.haulageMode,
  'status': instance.status,
  'from_node_name': instance.fromNodeName,
  'to_node_name': instance.toNodeName,
  'from_department': instance.fromDepartment,
  'to_department': instance.toDepartment,
  'carrier_name': instance.carrierName,
  'control_point': instance.controlPoint,
  'control_point_label': instance.controlPointLabel,
  'departed_at': instance.departedAt?.toIso8601String(),
  'arrived_at': instance.arrivedAt?.toIso8601String(),
};
