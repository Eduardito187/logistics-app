// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_order_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseOrderEnvelope _$PurchaseOrderEnvelopeFromJson(
  Map<String, dynamic> json,
) => PurchaseOrderEnvelope(
  data: json['data'] == null
      ? null
      : PurchaseOrder.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PurchaseOrderEnvelopeToJson(
  PurchaseOrderEnvelope instance,
) => <String, dynamic>{'data': instance.data};
