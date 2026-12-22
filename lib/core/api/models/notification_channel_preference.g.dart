// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_channel_preference.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationChannelPreference _$NotificationChannelPreferenceFromJson(
  Map<String, dynamic> json,
) => NotificationChannelPreference(
  channel: ChannelOption.fromJson(json['channel'] as String),
  enabled: json['enabled'] as bool,
);

Map<String, dynamic> _$NotificationChannelPreferenceToJson(
  NotificationChannelPreference instance,
) => <String, dynamic>{
  'channel': instance.channel,
  'enabled': instance.enabled,
};
