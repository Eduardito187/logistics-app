// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'app_warehouse_put_away_request_body.g.dart';

@JsonSerializable()
class AppWarehousePutAwayRequestBody {
  const AppWarehousePutAwayRequestBody({
    required this.barcode,
    required this.nodeId,
    required this.locationId,
    required this.quantity,
    this.reason,
  });

  factory AppWarehousePutAwayRequestBody.fromJson(Map<String, Object?> json) =>
      _$AppWarehousePutAwayRequestBodyFromJson(json);

  final String barcode;
  @JsonKey(name: 'node_id')
  final String nodeId;
  @JsonKey(name: 'location_id')
  final String locationId;
  final int quantity;
  final String? reason;

  Map<String, Object?> toJson() => _$AppWarehousePutAwayRequestBodyToJson(this);
}
