// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'app_picking_shipment_id_confirm_request_body.g.dart';

@JsonSerializable()
class AppPickingShipmentIdConfirmRequestBody {
  const AppPickingShipmentIdConfirmRequestBody({
    this.unitId,
    this.barcode,
    this.occurredAt,
  });

  factory AppPickingShipmentIdConfirmRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$AppPickingShipmentIdConfirmRequestBodyFromJson(json);

  @JsonKey(name: 'unit_id')
  final String? unitId;
  final String? barcode;
  @JsonKey(name: 'occurred_at')
  final DateTime? occurredAt;

  Map<String, Object?> toJson() =>
      _$AppPickingShipmentIdConfirmRequestBodyToJson(this);
}
