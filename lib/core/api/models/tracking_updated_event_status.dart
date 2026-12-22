// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// Estado visible vigente al emitir la señal.
@JsonEnum()
enum TrackingUpdatedEventStatus {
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
  @JsonValue('CANCELLED')
  cancelled('CANCELLED'),
  @JsonValue('RESCHEDULED')
  rescheduled('RESCHEDULED'),
  @JsonValue('RETURNED')
  returned('RETURNED'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const TrackingUpdatedEventStatus(this.json);

  factory TrackingUpdatedEventStatus.fromJson(String json) =>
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
  static List<TrackingUpdatedEventStatus> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
