// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receive_purchase_order_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReceivePurchaseOrderRequest _$ReceivePurchaseOrderRequestFromJson(
  Map<String, dynamic> json,
) => ReceivePurchaseOrderRequest(
  warehouseId: json['warehouse_id'] as String,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => Lines3.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ReceivePurchaseOrderRequestToJson(
  ReceivePurchaseOrderRequest instance,
) => <String, dynamic>{
  'warehouse_id': instance.warehouseId,
  'lines': instance.lines,
};
