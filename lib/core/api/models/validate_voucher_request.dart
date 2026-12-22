// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'validate_voucher_request.g.dart';

@JsonSerializable()
class ValidateVoucherRequest {
  const ValidateVoucherRequest({
    required this.code,
    this.storeCode,
    this.customerEmail,
  });

  factory ValidateVoucherRequest.fromJson(Map<String, Object?> json) =>
      _$ValidateVoucherRequestFromJson(json);

  final String code;
  @JsonKey(name: 'store_code')
  final String? storeCode;
  @JsonKey(name: 'customer_email')
  final String? customerEmail;

  Map<String, Object?> toJson() => _$ValidateVoucherRequestToJson(this);
}
