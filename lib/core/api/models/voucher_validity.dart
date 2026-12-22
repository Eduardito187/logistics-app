// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'voucher_validity.g.dart';

@JsonSerializable()
class VoucherValidity {
  const VoucherValidity({
    this.valid,
    this.amountCents,
    this.currency,
    this.amountFormatted,
    this.expiresAt,
    this.status,
    this.reason,
  });

  factory VoucherValidity.fromJson(Map<String, Object?> json) =>
      _$VoucherValidityFromJson(json);

  final bool? valid;
  @JsonKey(name: 'amount_cents')
  final int? amountCents;
  final String? currency;
  @JsonKey(name: 'amount_formatted')
  final String? amountFormatted;
  @JsonKey(name: 'expires_at')
  final String? expiresAt;
  final String? status;
  final String? reason;

  Map<String, Object?> toJson() => _$VoucherValidityToJson(this);
}
