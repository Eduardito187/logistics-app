// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'supply_line.dart';
import 'supply_order_status.dart';

part 'supply_order.g.dart';

@JsonSerializable()
class SupplyOrder {
  const SupplyOrder({
    required this.id,
    required this.reference,
    required this.originNodeId,
    required this.destinationNodeId,
    required this.status,
    required this.lines,
  });

  factory SupplyOrder.fromJson(Map<String, Object?> json) =>
      _$SupplyOrderFromJson(json);

  final String id;
  final String reference;
  @JsonKey(name: 'origin_node_id')
  final String originNodeId;
  @JsonKey(name: 'destination_node_id')
  final String destinationNodeId;
  final SupplyOrderStatus status;
  final List<SupplyLine> lines;

  Map<String, Object?> toJson() => _$SupplyOrderToJson(this);
}
