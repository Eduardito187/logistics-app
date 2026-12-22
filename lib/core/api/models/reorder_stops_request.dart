// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'reorder_stops_request.g.dart';

@JsonSerializable()
class ReorderStopsRequest {
  const ReorderStopsRequest({
    required this.shipmentIds,
    required this.occurredAt,
  });

  factory ReorderStopsRequest.fromJson(Map<String, Object?> json) =>
      _$ReorderStopsRequestFromJson(json);

  /// All pending+skipped shipment ids in the desired order
  @JsonKey(name: 'shipment_ids')
  final List<String> shipmentIds;

  /// When the reorder was requested (device clock)
  @JsonKey(name: 'occurred_at')
  final DateTime occurredAt;

  Map<String, Object?> toJson() => _$ReorderStopsRequestToJson(this);
}
