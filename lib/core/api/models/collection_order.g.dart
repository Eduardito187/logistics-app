// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CollectionOrder _$CollectionOrderFromJson(Map<String, dynamic> json) =>
    CollectionOrder(
      id: json['id'] as String,
      reference: json['reference'] as String,
      consolidationNodeId: json['consolidation_node_id'] as String,
      status: CollectionOrderStatus.fromJson(json['status'] as String),
      pickups: (json['pickups'] as List<dynamic>)
          .map((e) => PickupPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      vehicleId: json['vehicle_id'] as String?,
      date: json['date'] == null
          ? null
          : DateTime.parse(json['date'] as String),
    );

Map<String, dynamic> _$CollectionOrderToJson(CollectionOrder instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reference': instance.reference,
      'consolidation_node_id': instance.consolidationNodeId,
      'status': instance.status,
      'vehicle_id': instance.vehicleId,
      'date': instance.date?.toIso8601String(),
      'pickups': instance.pickups,
    };
