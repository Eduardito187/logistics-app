// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'pickup_point.dart';

part 'create_collection_order_request.g.dart';

@JsonSerializable()
class CreateCollectionOrderRequest {
  const CreateCollectionOrderRequest({
    required this.consolidationNodeId,
    required this.pickups,
  });

  factory CreateCollectionOrderRequest.fromJson(Map<String, Object?> json) =>
      _$CreateCollectionOrderRequestFromJson(json);

  @JsonKey(name: 'consolidation_node_id')
  final String consolidationNodeId;
  final List<PickupPoint> pickups;

  Map<String, Object?> toJson() => _$CreateCollectionOrderRequestToJson(this);
}
