// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_supply_order_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateSupplyOrderRequest _$CreateSupplyOrderRequestFromJson(
  Map<String, dynamic> json,
) => CreateSupplyOrderRequest(
  originNodeId: json['origin_node_id'] as String,
  destinationNodeId: json['destination_node_id'] as String,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => SupplyLine.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CreateSupplyOrderRequestToJson(
  CreateSupplyOrderRequest instance,
) => <String, dynamic>{
  'origin_node_id': instance.originNodeId,
  'destination_node_id': instance.destinationNodeId,
  'lines': instance.lines,
};
