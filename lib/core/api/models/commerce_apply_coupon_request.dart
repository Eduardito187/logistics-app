// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'commerce_apply_coupon_request.g.dart';

/// Coupon to apply to the cart; null clears it.
@JsonSerializable()
class CommerceApplyCouponRequest {
  const CommerceApplyCouponRequest({this.couponCode});

  factory CommerceApplyCouponRequest.fromJson(Map<String, Object?> json) =>
      _$CommerceApplyCouponRequestFromJson(json);

  @JsonKey(name: 'coupon_code')
  final String? couponCode;

  Map<String, Object?> toJson() => _$CommerceApplyCouponRequestToJson(this);
}
