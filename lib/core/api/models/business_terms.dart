// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'segment.dart';
import 'payment_term.dart';
import 'default_transport_mode.dart';

part 'business_terms.g.dart';

@JsonSerializable()
class BusinessTerms {
  const BusinessTerms({
    this.segment,
    this.paymentTerm,
    this.defaultTransportMode,
  });

  factory BusinessTerms.fromJson(Map<String, Object?> json) =>
      _$BusinessTermsFromJson(json);

  final Segment? segment;
  @JsonKey(name: 'payment_term')
  final PaymentTerm? paymentTerm;
  @JsonKey(name: 'default_transport_mode')
  final DefaultTransportMode? defaultTransportMode;

  Map<String, Object?> toJson() => _$BusinessTermsToJson(this);
}
