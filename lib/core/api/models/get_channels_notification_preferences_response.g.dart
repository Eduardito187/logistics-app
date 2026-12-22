// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_channels_notification_preferences_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetChannelsNotificationPreferencesResponse
_$GetChannelsNotificationPreferencesResponseFromJson(
  Map<String, dynamic> json,
) => GetChannelsNotificationPreferencesResponse(
  data: (json['data'] as List<dynamic>)
      .map(
        (e) =>
            NotificationChannelPreference.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$GetChannelsNotificationPreferencesResponseToJson(
  GetChannelsNotificationPreferencesResponse instance,
) => <String, dynamic>{'data': instance.data};
