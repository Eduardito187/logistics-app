// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'supplier.dart';

part 'supplier_envelope.g.dart';

@JsonSerializable()
class SupplierEnvelope {
  const SupplierEnvelope({this.data});

  factory SupplierEnvelope.fromJson(Map<String, Object?> json) =>
      _$SupplierEnvelopeFromJson(json);

  final Supplier? data;

  Map<String, Object?> toJson() => _$SupplierEnvelopeToJson(this);
}
