// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'record_warehouse_cycle_count_data.g.dart';

@JsonSerializable()
class RecordWarehouseCycleCountData {
  const RecordWarehouseCycleCountData({
    this.locationId,
    this.sku,
    this.productLabel,
    this.countedQuantity,
    this.countedBy,
  });

  factory RecordWarehouseCycleCountData.fromJson(Map<String, Object?> json) =>
      _$RecordWarehouseCycleCountDataFromJson(json);

  @JsonKey(name: 'location_id')
  final String? locationId;
  final String? sku;
  @JsonKey(name: 'product_label')
  final String? productLabel;
  @JsonKey(name: 'counted_quantity')
  final int? countedQuantity;
  @JsonKey(name: 'counted_by')
  final String? countedBy;

  Map<String, Object?> toJson() => _$RecordWarehouseCycleCountDataToJson(this);
}
