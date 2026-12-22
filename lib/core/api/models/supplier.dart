// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'contact.dart';
import 'supplier_status.dart';

part 'supplier.g.dart';

@JsonSerializable()
class Supplier {
  const Supplier({
    this.id,
    this.legalName,
    this.taxId,
    this.country,
    this.currency,
    this.defaultIncoterm,
    this.status,
    this.contact,
  });

  factory Supplier.fromJson(Map<String, Object?> json) =>
      _$SupplierFromJson(json);

  final String? id;
  @JsonKey(name: 'legal_name')
  final String? legalName;
  @JsonKey(name: 'tax_id')
  final String? taxId;
  final String? country;
  final String? currency;
  @JsonKey(name: 'default_incoterm')
  final String? defaultIncoterm;
  final SupplierStatus? status;
  final Contact? contact;

  Map<String, Object?> toJson() => _$SupplierToJson(this);
}
