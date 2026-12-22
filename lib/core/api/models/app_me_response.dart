// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'app_device_payload.dart';
import 'app_me_response_capabilities.dart';
import 'app_user_profile.dart';

part 'app_me_response.g.dart';

@JsonSerializable()
class AppMeResponse {
  const AppMeResponse({
    required this.user,
    required this.device,
    required this.abilities,
    this.capabilities,
  });

  factory AppMeResponse.fromJson(Map<String, Object?> json) =>
      _$AppMeResponseFromJson(json);

  final AppUserProfile user;
  final AppDevicePayload? device;
  final List<String> abilities;

  /// Capacidades (acciones permitidas) derivadas server-side del/los rol(es) del token y de las feature flags. La app las usa para armar su menú sin cablear por rol. Vacío si la cuenta no tiene rol válido.
  ///
  final List<AppMeResponseCapabilities>? capabilities;

  Map<String, Object?> toJson() => _$AppMeResponseToJson(this);
}
