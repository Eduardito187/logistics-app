// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'notification_channel_preference.dart';

part 'get_channels_notification_preferences_response.g.dart';

@JsonSerializable()
class GetChannelsNotificationPreferencesResponse {
  const GetChannelsNotificationPreferencesResponse({required this.data});

  factory GetChannelsNotificationPreferencesResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetChannelsNotificationPreferencesResponseFromJson(json);

  final List<NotificationChannelPreference> data;

  Map<String, Object?> toJson() =>
      _$GetChannelsNotificationPreferencesResponseToJson(this);
}
