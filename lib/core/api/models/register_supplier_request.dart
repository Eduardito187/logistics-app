// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'register_supplier_request.g.dart';

@JsonSerializable()
class RegisterSupplierRequest {
  const RegisterSupplierRequest({
    required this.legalName,
    required this.taxId,
    required this.country,
    required this.currency,
    required this.defaultIncoterm,
    required this.contactName,
    required this.email,
    this.phone,
  });

  factory RegisterSupplierRequest.fromJson(Map<String, Object?> json) =>
      _$RegisterSupplierRequestFromJson(json);

  @JsonKey(name: 'legal_name')
  final String legalName;
  @JsonKey(name: 'tax_id')
  final String taxId;
  final String country;
  final String currency;
  @JsonKey(name: 'default_incoterm')
  final String defaultIncoterm;
  @JsonKey(name: 'contact_name')
  final String contactName;
  final String email;
  final String? phone;

  Map<String, Object?> toJson() => _$RegisterSupplierRequestToJson(this);
}
