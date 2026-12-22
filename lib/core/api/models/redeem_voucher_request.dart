// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'redeem_voucher_request.g.dart';

@JsonSerializable()
class RedeemVoucherRequest {
  const RedeemVoucherRequest({
    required this.saleRef,
    required this.amountUsedCents,
    this.channel,
    this.storeCode,
    this.customerEmail,
  });

  factory RedeemVoucherRequest.fromJson(Map<String, Object?> json) =>
      _$RedeemVoucherRequestFromJson(json);

  /// Idempotency key of the redemption.
  @JsonKey(name: 'sale_ref')
  final String saleRef;
  @JsonKey(name: 'amount_used_cents')
  final int amountUsedCents;
  final String? channel;
  @JsonKey(name: 'store_code')
  final String? storeCode;
  @JsonKey(name: 'customer_email')
  final String? customerEmail;

  Map<String, Object?> toJson() => _$RedeemVoucherRequestToJson(this);
}
