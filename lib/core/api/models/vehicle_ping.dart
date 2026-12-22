// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'vehicle_ping.g.dart';

/// Una lectura GPS de un vehículo. Posición e instante obligatorios; el resto de la telemetría es opcional.
@JsonSerializable()
class VehiclePing {
  const VehiclePing({
    required this.lat,
    required this.lng,
    required this.recordedAt,
    this.speedKph,
    this.speedMps,
    this.heading,
    this.accuracyM,
    this.ignition,
    this.odometerM,
    this.deviceId,
    this.fixId,
  });

  factory VehiclePing.fromJson(Map<String, Object?> json) =>
      _$VehiclePingFromJson(json);

  final double lat;
  final double lng;
  @JsonKey(name: 'recorded_at')
  final DateTime recordedAt;

  /// Velocidad en km/h. Opcional. Si no viene y sí viene speed_mps, el backend convierte (× 3.6).
  @JsonKey(name: 'speed_kph')
  final double? speedKph;

  /// Velocidad en m/s (lo que manda la app). El backend la convierte a km/h; si vienen ambas, manda speed_kph.
  @JsonKey(name: 'speed_mps')
  final double? speedMps;
  final int? heading;
  @JsonKey(name: 'accuracy_m')
  final double? accuracyM;
  final bool? ignition;
  @JsonKey(name: 'odometer_m')
  final int? odometerM;
  @JsonKey(name: 'device_id')
  final String? deviceId;

  /// Client id of the fix; makes retries idempotent (fallback device_id + recorded_at).
  @JsonKey(name: 'fix_id')
  final String? fixId;

  Map<String, Object?> toJson() => _$VehiclePingToJson(this);
}
