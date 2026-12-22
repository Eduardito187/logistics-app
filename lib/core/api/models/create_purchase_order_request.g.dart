// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_purchase_order_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatePurchaseOrderRequest _$CreatePurchaseOrderRequestFromJson(
  Map<String, dynamic> json,
) => CreatePurchaseOrderRequest(
  supplierId: json['supplier_id'] as String,
  currency: json['currency'] as String,
  incoterm: json['incoterm'] as String,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => Lines.fromJson(e as Map<String, dynamic>))
      .toList(),
  isImport: json['is_import'] as bool? ?? false,
);

Map<String, dynamic> _$CreatePurchaseOrderRequestToJson(
  CreatePurchaseOrderRequest instance,
) => <String, dynamic>{
  'supplier_id': instance.supplierId,
  'currency': instance.currency,
  'incoterm': instance.incoterm,
  'is_import': instance.isImport,
  'lines': instance.lines,
};
