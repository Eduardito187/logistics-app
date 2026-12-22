// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'delivery.dart';

part 'post_app_deliveries_shipment_id_resolve_failure_response.g.dart';

@JsonSerializable()
class PostAppDeliveriesShipmentIdResolveFailureResponse {
  const PostAppDeliveriesShipmentIdResolveFailureResponse({required this.data});

  factory PostAppDeliveriesShipmentIdResolveFailureResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostAppDeliveriesShipmentIdResolveFailureResponseFromJson(json);

  final Delivery data;

  Map<String, Object?> toJson() =>
      _$PostAppDeliveriesShipmentIdResolveFailureResponseToJson(this);
}
