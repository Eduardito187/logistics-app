// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'put_channels_notification_preferences_channel_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PutChannelsNotificationPreferencesChannelResponse
_$PutChannelsNotificationPreferencesChannelResponseFromJson(
  Map<String, dynamic> json,
) => PutChannelsNotificationPreferencesChannelResponse(
  data: NotificationChannelPreference.fromJson(
    json['data'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PutChannelsNotificationPreferencesChannelResponseToJson(
  PutChannelsNotificationPreferencesChannelResponse instance,
) => <String, dynamic>{'data': instance.data};
