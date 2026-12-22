// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'pickup_point.g.dart';

@JsonSerializable()
class PickupPoint {
  const PickupPoint({required this.nodeId, this.lat, this.lng, this.address});

  factory PickupPoint.fromJson(Map<String, Object?> json) =>
      _$PickupPointFromJson(json);

  @JsonKey(name: 'node_id')
  final String nodeId;
  final double? lat;
  final double? lng;
  final String? address;

  Map<String, Object?> toJson() => _$PickupPointToJson(this);
}
