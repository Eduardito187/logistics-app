// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'redeem_voucher_data.dart';

part 'post_integrations_vouchers_code_redeem_response.g.dart';

@JsonSerializable()
class PostIntegrationsVouchersCodeRedeemResponse {
  const PostIntegrationsVouchersCodeRedeemResponse({this.data});

  factory PostIntegrationsVouchersCodeRedeemResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostIntegrationsVouchersCodeRedeemResponseFromJson(json);

  final RedeemVoucherData? data;

  Map<String, Object?> toJson() =>
      _$PostIntegrationsVouchersCodeRedeemResponseToJson(this);
}
