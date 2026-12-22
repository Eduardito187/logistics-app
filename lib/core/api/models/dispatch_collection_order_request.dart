// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'dispatch_collection_order_request.g.dart';

@JsonSerializable()
class DispatchCollectionOrderRequest {
  const DispatchCollectionOrderRequest({
    required this.vehicleId,
    required this.date,
  });

  factory DispatchCollectionOrderRequest.fromJson(Map<String, Object?> json) =>
      _$DispatchCollectionOrderRequestFromJson(json);

  @JsonKey(name: 'vehicle_id')
  final String vehicleId;
  final DateTime date;

  Map<String, Object?> toJson() => _$DispatchCollectionOrderRequestToJson(this);
}
