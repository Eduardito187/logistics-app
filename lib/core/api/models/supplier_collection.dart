// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'list_meta.dart';
import 'supplier.dart';

part 'supplier_collection.g.dart';

@JsonSerializable()
class SupplierCollection {
  const SupplierCollection({this.data, this.meta});

  factory SupplierCollection.fromJson(Map<String, Object?> json) =>
      _$SupplierCollectionFromJson(json);

  final List<Supplier>? data;
  final ListMeta? meta;

  Map<String, Object?> toJson() => _$SupplierCollectionToJson(this);
}
