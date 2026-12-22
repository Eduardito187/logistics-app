// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'hold_voucher_data.g.dart';

@JsonSerializable()
class HoldVoucherData {
  const HoldVoucherData({this.accepted, this.held, this.ttlMinutes});

  factory HoldVoucherData.fromJson(Map<String, Object?> json) =>
      _$HoldVoucherDataFromJson(json);

  final bool? accepted;
  final bool? held;
  @JsonKey(name: 'ttl_minutes')
  final int? ttlMinutes;

  Map<String, Object?> toJson() => _$HoldVoucherDataToJson(this);
}
