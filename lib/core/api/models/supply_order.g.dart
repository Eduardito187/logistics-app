// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supply_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplyOrder _$SupplyOrderFromJson(Map<String, dynamic> json) => SupplyOrder(
  id: json['id'] as String,
  reference: json['reference'] as String,
  originNodeId: json['origin_node_id'] as String,
  destinationNodeId: json['destination_node_id'] as String,
  status: SupplyOrderStatus.fromJson(json['status'] as String),
  lines: (json['lines'] as List<dynamic>)
      .map((e) => SupplyLine.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SupplyOrderToJson(SupplyOrder instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reference': instance.reference,
      'origin_node_id': instance.originNodeId,
      'destination_node_id': instance.destinationNodeId,
      'status': instance.status,
      'lines': instance.lines,
    };
