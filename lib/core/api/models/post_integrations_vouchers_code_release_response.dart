// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'release_voucher_hold_data.dart';

part 'post_integrations_vouchers_code_release_response.g.dart';

@JsonSerializable()
class PostIntegrationsVouchersCodeReleaseResponse {
  const PostIntegrationsVouchersCodeReleaseResponse({this.data});

  factory PostIntegrationsVouchersCodeReleaseResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostIntegrationsVouchersCodeReleaseResponseFromJson(json);

  final ReleaseVoucherHoldData? data;

  Map<String, Object?> toJson() =>
      _$PostIntegrationsVouchersCodeReleaseResponseToJson(this);
}
