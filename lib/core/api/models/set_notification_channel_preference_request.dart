// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'set_notification_channel_preference_request.g.dart';

@JsonSerializable()
class SetNotificationChannelPreferenceRequest {
  const SetNotificationChannelPreferenceRequest({required this.enabled});

  factory SetNotificationChannelPreferenceRequest.fromJson(
    Map<String, Object?> json,
  ) => _$SetNotificationChannelPreferenceRequestFromJson(json);

  /// true = opt-in, false = opt-out of this channel.
  final bool enabled;

  Map<String, Object?> toJson() =>
      _$SetNotificationChannelPreferenceRequestToJson(this);
}
