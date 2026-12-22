// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// Salida posible tras una entrega fallida.
@JsonEnum()
enum FailureResolution {
  @JsonValue('RESCHEDULED')
  rescheduled('RESCHEDULED'),
  @JsonValue('RETRY_TODAY')
  retryToday('RETRY_TODAY'),
  @JsonValue('RETURN_TO_WAREHOUSE')
  returnToWarehouse('RETURN_TO_WAREHOUSE'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const FailureResolution(this.json);

  factory FailureResolution.fromJson(String json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;
  String toJson() {
    final value = json;
    if (value == null) {
      throw StateError(
        'Cannot convert enum value with null JSON representation to String. '
        'This usually happens for \$unknown or @JsonValue(null) entries.',
      );
    }
    return value as String;
  }

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<FailureResolution> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
