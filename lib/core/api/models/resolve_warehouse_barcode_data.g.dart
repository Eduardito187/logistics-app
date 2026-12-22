// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resolve_warehouse_barcode_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResolveWarehouseBarcodeData _$ResolveWarehouseBarcodeDataFromJson(
  Map<String, dynamic> json,
) => ResolveWarehouseBarcodeData(
  barcode: json['barcode'] as String,
  sku: json['sku'] as String,
  productLabel: json['product_label'] as String,
);

Map<String, dynamic> _$ResolveWarehouseBarcodeDataToJson(
  ResolveWarehouseBarcodeData instance,
) => <String, dynamic>{
  'barcode': instance.barcode,
  'sku': instance.sku,
  'product_label': instance.productLabel,
};
