// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reorder_stops_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReorderStopsRequest _$ReorderStopsRequestFromJson(Map<String, dynamic> json) =>
    ReorderStopsRequest(
      shipmentIds: (json['shipment_ids'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      occurredAt: DateTime.parse(json['occurred_at'] as String),
    );

Map<String, dynamic> _$ReorderStopsRequestToJson(
  ReorderStopsRequest instance,
) => <String, dynamic>{
  'shipment_ids': instance.shipmentIds,
  'occurred_at': instance.occurredAt.toIso8601String(),
};
