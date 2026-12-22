// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// ETA provenance without leaking the internal method: "predicted" (traffic-aware, C3), "planned" (geometric fallback) or null (no ETA). Fail-open.
///
@JsonEnum()
enum PublicTrackingEtaSource {
  @JsonValue('predicted')
  predicted('predicted'),
  @JsonValue('planned')
  planned('planned'),

  /// The name has been replaced because it contains a keyword. Original name: `null`.
  @JsonValue(null)
  valueNull(null),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const PublicTrackingEtaSource(this.json);

  factory PublicTrackingEtaSource.fromJson(String? json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;
  String? toJson() {
    final value = json;
    if (value == null) {
      throw StateError(
        'Cannot convert enum value with null JSON representation to String?. '
        'This usually happens for \$unknown or @JsonValue(null) entries.',
      );
    }
    return value as String?;
  }

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<PublicTrackingEtaSource> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
