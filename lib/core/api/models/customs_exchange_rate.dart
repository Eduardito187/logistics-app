// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'customs_exchange_rate.g.dart';

@JsonSerializable()
class CustomsExchangeRate {
  const CustomsExchangeRate({
    required this.fromCurrency,
    required this.toCurrency,
    required this.rateMicros,
  });

  factory CustomsExchangeRate.fromJson(Map<String, Object?> json) =>
      _$CustomsExchangeRateFromJson(json);

  @JsonKey(name: 'from_currency')
  final String fromCurrency;
  @JsonKey(name: 'to_currency')
  final String toCurrency;

  /// Tipo de cambio x 1e6 (micros).
  @JsonKey(name: 'rate_micros')
  final int rateMicros;

  Map<String, Object?> toJson() => _$CustomsExchangeRateToJson(this);
}
