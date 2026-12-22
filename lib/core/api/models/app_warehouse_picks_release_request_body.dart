// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'app_warehouse_picks_release_request_body.g.dart';

@JsonSerializable()
class AppWarehousePicksReleaseRequestBody {
  const AppWarehousePicksReleaseRequestBody({
    required this.locationId,
    required this.sku,
    required this.quantity,
  });

  factory AppWarehousePicksReleaseRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$AppWarehousePicksReleaseRequestBodyFromJson(json);

  @JsonKey(name: 'location_id')
  final String locationId;
  final String sku;
  final int quantity;

  Map<String, Object?> toJson() =>
      _$AppWarehousePicksReleaseRequestBodyToJson(this);
}
