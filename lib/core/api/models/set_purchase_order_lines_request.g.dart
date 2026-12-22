// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_purchase_order_lines_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetPurchaseOrderLinesRequest _$SetPurchaseOrderLinesRequestFromJson(
  Map<String, dynamic> json,
) => SetPurchaseOrderLinesRequest(
  lines: (json['lines'] as List<dynamic>)
      .map((e) => Lines2.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SetPurchaseOrderLinesRequestToJson(
  SetPurchaseOrderLinesRequest instance,
) => <String, dynamic>{'lines': instance.lines};
