// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'collection_order_status.dart';
import 'pickup_point.dart';

part 'collection_order.g.dart';

@JsonSerializable()
class CollectionOrder {
  const CollectionOrder({
    required this.id,
    required this.reference,
    required this.consolidationNodeId,
    required this.status,
    required this.pickups,
    this.vehicleId,
    this.date,
  });

  factory CollectionOrder.fromJson(Map<String, Object?> json) =>
      _$CollectionOrderFromJson(json);

  final String id;
  final String reference;
  @JsonKey(name: 'consolidation_node_id')
  final String consolidationNodeId;
  final CollectionOrderStatus status;
  @JsonKey(name: 'vehicle_id')
  final String? vehicleId;
  final DateTime? date;
  final List<PickupPoint> pickups;

  Map<String, Object?> toJson() => _$CollectionOrderToJson(this);
}
