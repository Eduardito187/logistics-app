// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'pick_worklist.dart';

part 'post_app_picking_shipment_id_response.g.dart';

@JsonSerializable()
class PostAppPickingShipmentIdResponse {
  const PostAppPickingShipmentIdResponse({this.data});

  factory PostAppPickingShipmentIdResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostAppPickingShipmentIdResponseFromJson(json);

  final PickWorklist? data;

  Map<String, Object?> toJson() =>
      _$PostAppPickingShipmentIdResponseToJson(this);
}
