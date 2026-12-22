// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_collection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierCollection _$SupplierCollectionFromJson(Map<String, dynamic> json) =>
    SupplierCollection(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Supplier.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: json['meta'] == null
          ? null
          : ListMeta.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SupplierCollectionToJson(SupplierCollection instance) =>
    <String, dynamic>{'data': instance.data, 'meta': instance.meta};
