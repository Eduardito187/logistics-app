// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_collection_order_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateCollectionOrderRequest _$CreateCollectionOrderRequestFromJson(
  Map<String, dynamic> json,
) => CreateCollectionOrderRequest(
  consolidationNodeId: json['consolidation_node_id'] as String,
  pickups: (json['pickups'] as List<dynamic>)
      .map((e) => PickupPoint.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CreateCollectionOrderRequestToJson(
  CreateCollectionOrderRequest instance,
) => <String, dynamic>{
  'consolidation_node_id': instance.consolidationNodeId,
  'pickups': instance.pickups,
};
