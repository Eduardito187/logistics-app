// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'put_away_scanned_stock_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PutAwayScannedStockData _$PutAwayScannedStockDataFromJson(
  Map<String, dynamic> json,
) => PutAwayScannedStockData(
  barcode: json['barcode'] as String?,
  sku: json['sku'] as String?,
  productLabel: json['product_label'] as String?,
  nodeId: json['node_id'] as String?,
  locationId: json['location_id'] as String?,
  quantity: (json['quantity'] as num?)?.toInt(),
);

Map<String, dynamic> _$PutAwayScannedStockDataToJson(
  PutAwayScannedStockData instance,
) => <String, dynamic>{
  'barcode': instance.barcode,
  'sku': instance.sku,
  'product_label': instance.productLabel,
  'node_id': instance.nodeId,
  'location_id': instance.locationId,
  'quantity': instance.quantity,
};
