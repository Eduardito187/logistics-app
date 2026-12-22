// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_order_collection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseOrderCollection _$PurchaseOrderCollectionFromJson(
  Map<String, dynamic> json,
) => PurchaseOrderCollection(
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => PurchaseOrder.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: json['meta'] == null
      ? null
      : ListMeta.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PurchaseOrderCollectionToJson(
  PurchaseOrderCollection instance,
) => <String, dynamic>{'data': instance.data, 'meta': instance.meta};
