// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// Estado visible del pedido de cara al cliente (ciclo de vida del seguimiento). Flujo: PENDING → PROCESSING → IN_PROGRESS → LOADED → ON_THE_WAY → DELIVERED; con CANCELLED, RESCHEDULED (reprogramada), FAILED (intento fallido), RETURNED (devuelta) y HANDED_TO_CARRIER (entregado a la transportadora) y AT_DESTINATION_COORDINATING (en destino, en coordinacion) en el flujo tercerizado.
@JsonEnum()
enum VisibleStatus {
  @JsonValue('PENDING')
  pending('PENDING'),
  @JsonValue('PROCESSING')
  processing('PROCESSING'),
  @JsonValue('IN_PROGRESS')
  inProgress('IN_PROGRESS'),
  @JsonValue('LOADED')
  loaded('LOADED'),
  @JsonValue('ON_THE_WAY')
  onTheWay('ON_THE_WAY'),
  @JsonValue('HANDED_TO_CARRIER')
  handedToCarrier('HANDED_TO_CARRIER'),
  @JsonValue('AT_DESTINATION_COORDINATING')
  atDestinationCoordinating('AT_DESTINATION_COORDINATING'),
  @JsonValue('DELIVERED')
  delivered('DELIVERED'),
  @JsonValue('FAILED')
  failed('FAILED'),
  @JsonValue('RESCHEDULED')
  rescheduled('RESCHEDULED'),
  @JsonValue('CANCELLED')
  cancelled('CANCELLED'),
  @JsonValue('RETURNED')
  returned('RETURNED'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const VisibleStatus(this.json);

  factory VisibleStatus.fromJson(String json) =>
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
  static List<VisibleStatus> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
