// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'customs_valuation.g.dart';

@JsonSerializable()
class CustomsValuation {
  const CustomsValuation({
    required this.currency,
    required this.fobCents,
    required this.freightCents,
    required this.insuranceCents,
    required this.cifCents,
  });

  factory CustomsValuation.fromJson(Map<String, Object?> json) =>
      _$CustomsValuationFromJson(json);

  final String currency;

  /// Valor FOB en centavos.
  @JsonKey(name: 'fob_cents')
  final int fobCents;
  @JsonKey(name: 'freight_cents')
  final int freightCents;
  @JsonKey(name: 'insurance_cents')
  final int insuranceCents;

  /// CIF derivado = FOB + flete + seguro.
  @JsonKey(name: 'cif_cents')
  final int cifCents;

  Map<String, Object?> toJson() => _$CustomsValuationToJson(this);
}
