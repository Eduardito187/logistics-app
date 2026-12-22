// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'notification_channel_preference.dart';

part 'put_channels_notification_preferences_channel_response.g.dart';

@JsonSerializable()
class PutChannelsNotificationPreferencesChannelResponse {
  const PutChannelsNotificationPreferencesChannelResponse({required this.data});

  factory PutChannelsNotificationPreferencesChannelResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PutChannelsNotificationPreferencesChannelResponseFromJson(json);

  final NotificationChannelPreference data;

  Map<String, Object?> toJson() =>
      _$PutChannelsNotificationPreferencesChannelResponseToJson(this);
}
