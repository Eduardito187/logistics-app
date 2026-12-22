// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'cash_collection_entry_method.dart';

part 'cash_collection_entry.g.dart';

@JsonSerializable()
class CashCollectionEntry {
  const CashCollectionEntry({
    required this.deliveryId,
    required this.method,
    required this.amountCents,
    required this.currency,
    required this.occurredAt,
    this.shipmentId,
  });

  factory CashCollectionEntry.fromJson(Map<String, Object?> json) =>
      _$CashCollectionEntryFromJson(json);

  @JsonKey(name: 'delivery_id')
  final String deliveryId;
  @JsonKey(name: 'shipment_id')
  final String? shipmentId;
  final CashCollectionEntryMethod method;
  @JsonKey(name: 'amount_cents')
  final int amountCents;
  final String currency;
  @JsonKey(name: 'occurred_at')
  final DateTime occurredAt;

  Map<String, Object?> toJson() => _$CashCollectionEntryToJson(this);
}
