// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'app_warehouse_picks_confirm_request_body.g.dart';

@JsonSerializable()
class AppWarehousePicksConfirmRequestBody {
  const AppWarehousePicksConfirmRequestBody({
    required this.locationId,
    required this.sku,
    required this.quantity,
  });

  factory AppWarehousePicksConfirmRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$AppWarehousePicksConfirmRequestBodyFromJson(json);

  @JsonKey(name: 'location_id')
  final String locationId;
  final String sku;
  final int quantity;

  Map<String, Object?> toJson() =>
      _$AppWarehousePicksConfirmRequestBodyToJson(this);
}
