// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'purchase_order.dart';

part 'purchase_order_envelope.g.dart';

@JsonSerializable()
class PurchaseOrderEnvelope {
  const PurchaseOrderEnvelope({this.data});

  factory PurchaseOrderEnvelope.fromJson(Map<String, Object?> json) =>
      _$PurchaseOrderEnvelopeFromJson(json);

  final PurchaseOrder? data;

  Map<String, Object?> toJson() => _$PurchaseOrderEnvelopeToJson(this);
}
