// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_barcodes_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductBarcodesInput _$ProductBarcodesInputFromJson(
  Map<String, dynamic> json,
) => ProductBarcodesInput(
  barcodes: (json['barcodes'] as List<dynamic>)
      .map((e) => ProductBarcode.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductBarcodesInputToJson(
  ProductBarcodesInput instance,
) => <String, dynamic>{'barcodes': instance.barcodes};
