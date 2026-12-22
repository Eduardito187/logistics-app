// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseOrder _$PurchaseOrderFromJson(Map<String, dynamic> json) =>
    PurchaseOrder(
      id: json['id'] as String?,
      number: json['number'] as String?,
      supplierId: json['supplier_id'] as String?,
      currency: json['currency'] as String?,
      incoterm: json['incoterm'] as String?,
      status: json['status'] == null
          ? null
          : PurchaseOrderStatus.fromJson(json['status'] as String),
      lines: (json['lines'] as List<dynamic>?)
          ?.map((e) => PoLine.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PurchaseOrderToJson(PurchaseOrder instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number': instance.number,
      'supplier_id': instance.supplierId,
      'currency': instance.currency,
      'incoterm': instance.incoterm,
      'status': instance.status,
      'lines': instance.lines,
    };
