// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'supplier_ref.g.dart';

@JsonSerializable()
class SupplierRef {
  const SupplierRef({this.code, this.name});

  factory SupplierRef.fromJson(Map<String, Object?> json) =>
      _$SupplierRefFromJson(json);

  final String? code;
  final String? name;

  Map<String, Object?> toJson() => _$SupplierRefToJson(this);
}
