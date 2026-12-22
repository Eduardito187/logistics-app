// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'list_meta.dart';
import 'purchase_order.dart';

part 'purchase_order_collection.g.dart';

@JsonSerializable()
class PurchaseOrderCollection {
  const PurchaseOrderCollection({this.data, this.meta});

  factory PurchaseOrderCollection.fromJson(Map<String, Object?> json) =>
      _$PurchaseOrderCollectionFromJson(json);

  final List<PurchaseOrder>? data;
  final ListMeta? meta;

  Map<String, Object?> toJson() => _$PurchaseOrderCollectionToJson(this);
}
