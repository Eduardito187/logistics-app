// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'pick_worklist.dart';

part 'post_app_picking_shipment_id_confirm_response.g.dart';

@JsonSerializable()
class PostAppPickingShipmentIdConfirmResponse {
  const PostAppPickingShipmentIdConfirmResponse({this.data});

  factory PostAppPickingShipmentIdConfirmResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostAppPickingShipmentIdConfirmResponseFromJson(json);

  final PickWorklist? data;

  Map<String, Object?> toJson() =>
      _$PostAppPickingShipmentIdConfirmResponseToJson(this);
}
