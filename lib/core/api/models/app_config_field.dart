// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'app_config_field.g.dart';

@JsonSerializable()
class AppConfigField {
  const AppConfigField({
    required this.geofenceRadiusM,
    required this.signatureRequired,
  });

  factory AppConfigField.fromJson(Map<String, Object?> json) =>
      _$AppConfigFieldFromJson(json);

  @JsonKey(name: 'geofence_radius_m')
  final int geofenceRadiusM;

  /// Obsoleto. La firma del cliente en el POD se retiró; la prueba es la foto. Se conserva por compatibilidad y SIEMPRE es false.
  @JsonKey(name: 'signature_required')
  final bool signatureRequired;

  Map<String, Object?> toJson() => _$AppConfigFieldToJson(this);
}
