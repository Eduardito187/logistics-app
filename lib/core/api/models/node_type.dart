// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

@JsonEnum()
enum NodeType {
  @JsonValue('distribution_center')
  distributionCenter('distribution_center'),
  @JsonValue('store')
  store('store'),
  @JsonValue('pickup_point')
  pickupPoint('pickup_point'),
  @JsonValue('central_warehouse')
  centralWarehouse('central_warehouse'),
  @JsonValue('carrier_hub')
  carrierHub('carrier_hub'),
  @JsonValue('bonded_warehouse')
  bondedWarehouse('bonded_warehouse'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const NodeType(this.json);

  factory NodeType.fromJson(String json) =>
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
  static List<NodeType> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
