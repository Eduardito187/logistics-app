// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'app_warehouse_cycle_count_request_body.g.dart';

@JsonSerializable()
class AppWarehouseCycleCountRequestBody {
  const AppWarehouseCycleCountRequestBody({
    required this.locationId,
    required this.sku,
    required this.countedQuantity,
  });

  factory AppWarehouseCycleCountRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$AppWarehouseCycleCountRequestBodyFromJson(json);

  @JsonKey(name: 'location_id')
  final String locationId;
  final String sku;
  @JsonKey(name: 'counted_quantity')
  final int countedQuantity;

  Map<String, Object?> toJson() =>
      _$AppWarehouseCycleCountRequestBodyToJson(this);
}
