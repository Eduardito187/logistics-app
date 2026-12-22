// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'hold_voucher_request.g.dart';

@JsonSerializable()
class HoldVoucherRequest {
  const HoldVoucherRequest({this.channel, this.storeCode, this.ttlMinutes});

  factory HoldVoucherRequest.fromJson(Map<String, Object?> json) =>
      _$HoldVoucherRequestFromJson(json);

  final String? channel;
  @JsonKey(name: 'store_code')
  final String? storeCode;

  /// Defaults to the voucher policy hold ttl when absent.
  @JsonKey(name: 'ttl_minutes')
  final int? ttlMinutes;

  Map<String, Object?> toJson() => _$HoldVoucherRequestToJson(this);
}
