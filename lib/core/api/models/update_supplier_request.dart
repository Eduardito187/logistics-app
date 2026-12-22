// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'update_supplier_request.g.dart';

@JsonSerializable()
class UpdateSupplierRequest {
  const UpdateSupplierRequest({
    required this.legalName,
    required this.country,
    required this.currency,
    required this.defaultIncoterm,
    required this.contactName,
    required this.email,
    this.phone,
  });

  factory UpdateSupplierRequest.fromJson(Map<String, Object?> json) =>
      _$UpdateSupplierRequestFromJson(json);

  @JsonKey(name: 'legal_name')
  final String legalName;
  final String country;
  final String currency;
  @JsonKey(name: 'default_incoterm')
  final String defaultIncoterm;
  @JsonKey(name: 'contact_name')
  final String contactName;
  final String email;
  final String? phone;

  Map<String, Object?> toJson() => _$UpdateSupplierRequestToJson(this);
}
