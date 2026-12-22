// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'redeem_voucher_data.g.dart';

@JsonSerializable()
class RedeemVoucherData {
  const RedeemVoucherData({this.accepted, this.redeemed, this.saleRef});

  factory RedeemVoucherData.fromJson(Map<String, Object?> json) =>
      _$RedeemVoucherDataFromJson(json);

  final bool? accepted;
  final bool? redeemed;
  @JsonKey(name: 'sale_ref')
  final String? saleRef;

  Map<String, Object?> toJson() => _$RedeemVoucherDataToJson(this);
}
