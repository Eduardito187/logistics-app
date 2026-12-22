// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'hold_voucher_data.dart';

part 'post_integrations_vouchers_code_hold_response.g.dart';

@JsonSerializable()
class PostIntegrationsVouchersCodeHoldResponse {
  const PostIntegrationsVouchersCodeHoldResponse({this.data});

  factory PostIntegrationsVouchersCodeHoldResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostIntegrationsVouchersCodeHoldResponseFromJson(json);

  final HoldVoucherData? data;

  Map<String, Object?> toJson() =>
      _$PostIntegrationsVouchersCodeHoldResponseToJson(this);
}
