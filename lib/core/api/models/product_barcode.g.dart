// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_barcode.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductBarcode _$ProductBarcodeFromJson(Map<String, dynamic> json) =>
    ProductBarcode(
      gtin: json['gtin'] as String,
      packLevel: ProductBarcodePackLevel.fromJson(json['pack_level'] as String),
      sku: json['sku'] as String?,
    );

Map<String, dynamic> _$ProductBarcodeToJson(ProductBarcode instance) =>
    <String, dynamic>{
      'gtin': instance.gtin,
      'pack_level': instance.packLevel,
      'sku': instance.sku,
    };
