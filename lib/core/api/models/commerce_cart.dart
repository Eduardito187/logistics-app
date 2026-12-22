// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'commerce_applied_promotion.dart';
import 'commerce_cart_line.dart';

part 'commerce_cart.g.dart';

@JsonSerializable()
class CommerceCart {
  const CommerceCart({
    required this.id,
    required this.sessionId,
    required this.status,
    required this.currency,
    required this.lines,
    required this.totalCents,
    this.customerId,
    this.subtotalCents,
    this.discountCents,
    this.freeShipping,
    this.couponCode,
    this.appliedPromotions,
  });

  factory CommerceCart.fromJson(Map<String, Object?> json) =>
      _$CommerceCartFromJson(json);

  final String id;
  @JsonKey(name: 'customer_id')
  final String? customerId;
  @JsonKey(name: 'session_id')
  final String sessionId;

  /// Cart status (e.g. open, converted).
  final String status;
  final String currency;
  final List<CommerceCartLine> lines;

  /// Sum of the cart lines before promotions (gross).
  @JsonKey(name: 'subtotal_cents')
  final int? subtotalCents;

  /// Total promotional discount applied (M3). Dynamically re-evaluated on each read.
  @JsonKey(name: 'discount_cents')
  final int? discountCents;

  /// Net total after promotions (subtotal_cents - discount_cents, floored at 0).
  @JsonKey(name: 'total_cents')
  final int totalCents;

  /// True when an applied promotion grants free shipping.
  @JsonKey(name: 'free_shipping')
  final bool? freeShipping;

  /// Coupon code applied to the cart, if any.
  @JsonKey(name: 'coupon_code')
  final String? couponCode;

  /// Promotions applied to the cart total (M3).
  @JsonKey(name: 'applied_promotions')
  final List<CommerceAppliedPromotion>? appliedPromotions;

  Map<String, Object?> toJson() => _$CommerceCartToJson(this);
}
