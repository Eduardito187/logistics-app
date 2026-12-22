// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'put_away_scanned_stock_data.g.dart';

@JsonSerializable()
class PutAwayScannedStockData {
  const PutAwayScannedStockData({
    this.barcode,
    this.sku,
    this.productLabel,
    this.nodeId,
    this.locationId,
    this.quantity,
  });

  factory PutAwayScannedStockData.fromJson(Map<String, Object?> json) =>
      _$PutAwayScannedStockDataFromJson(json);

  final String? barcode;
  final String? sku;
  @JsonKey(name: 'product_label')
  final String? productLabel;
  @JsonKey(name: 'node_id')
  final String? nodeId;
  @JsonKey(name: 'location_id')
  final String? locationId;
  final int? quantity;

  Map<String, Object?> toJson() => _$PutAwayScannedStockDataToJson(this);
}
