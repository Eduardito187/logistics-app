// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_config_field.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppConfigField _$AppConfigFieldFromJson(Map<String, dynamic> json) =>
    AppConfigField(
      geofenceRadiusM: (json['geofence_radius_m'] as num).toInt(),
      signatureRequired: json['signature_required'] as bool,
    );

Map<String, dynamic> _$AppConfigFieldToJson(AppConfigField instance) =>
    <String, dynamic>{
      'geofence_radius_m': instance.geofenceRadiusM,
      'signature_required': instance.signatureRequired,
    };
