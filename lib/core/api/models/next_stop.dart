// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'next_stop.g.dart';

@JsonSerializable()
class NextStop {
  const NextStop({
    required this.orderReference,
    required this.customerName,
    required this.address,
    required this.etaIso,
  });

  factory NextStop.fromJson(Map<String, Object?> json) =>
      _$NextStopFromJson(json);

  @JsonKey(name: 'order_reference')
  final String orderReference;
  @JsonKey(name: 'customer_name')
  final String customerName;
  final String address;

  /// Live/planned ETA in ISO 8601, or null.
  @JsonKey(name: 'eta_iso')
  final DateTime? etaIso;

  Map<String, Object?> toJson() => _$NextStopToJson(this);
}
