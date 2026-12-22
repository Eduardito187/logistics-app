// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'release_voucher_hold_data.g.dart';

@JsonSerializable()
class ReleaseVoucherHoldData {
  const ReleaseVoucherHoldData({this.accepted, this.released});

  factory ReleaseVoucherHoldData.fromJson(Map<String, Object?> json) =>
      _$ReleaseVoucherHoldDataFromJson(json);

  final bool? accepted;
  final bool? released;

  Map<String, Object?> toJson() => _$ReleaseVoucherHoldDataToJson(this);
}
