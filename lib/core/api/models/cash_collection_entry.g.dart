// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_collection_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CashCollectionEntry _$CashCollectionEntryFromJson(Map<String, dynamic> json) =>
    CashCollectionEntry(
      deliveryId: json['delivery_id'] as String,
      method: CashCollectionEntryMethod.fromJson(json['method'] as String),
      amountCents: (json['amount_cents'] as num).toInt(),
      currency: json['currency'] as String,
      occurredAt: DateTime.parse(json['occurred_at'] as String),
      shipmentId: json['shipment_id'] as String?,
    );

Map<String, dynamic> _$CashCollectionEntryToJson(
  CashCollectionEntry instance,
) => <String, dynamic>{
  'delivery_id': instance.deliveryId,
  'shipment_id': instance.shipmentId,
  'method': instance.method,
  'amount_cents': instance.amountCents,
  'currency': instance.currency,
  'occurred_at': instance.occurredAt.toIso8601String(),
};
