// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'voucher_validity.dart';

part 'post_integrations_vouchers_validate_response.g.dart';

@JsonSerializable()
class PostIntegrationsVouchersValidateResponse {
  const PostIntegrationsVouchersValidateResponse({this.data});

  factory PostIntegrationsVouchersValidateResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostIntegrationsVouchersValidateResponseFromJson(json);

  final VoucherValidity? data;

  Map<String, Object?> toJson() =>
      _$PostIntegrationsVouchersValidateResponseToJson(this);
}
