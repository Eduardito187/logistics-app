// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'supply_line.dart';

part 'create_supply_order_request.g.dart';

@JsonSerializable()
class CreateSupplyOrderRequest {
  const CreateSupplyOrderRequest({
    required this.originNodeId,
    required this.destinationNodeId,
    required this.lines,
  });

  factory CreateSupplyOrderRequest.fromJson(Map<String, Object?> json) =>
      _$CreateSupplyOrderRequestFromJson(json);

  @JsonKey(name: 'origin_node_id')
  final String originNodeId;
  @JsonKey(name: 'destination_node_id')
  final String destinationNodeId;
  final List<SupplyLine> lines;

  Map<String, Object?> toJson() => _$CreateSupplyOrderRequestToJson(this);
}
