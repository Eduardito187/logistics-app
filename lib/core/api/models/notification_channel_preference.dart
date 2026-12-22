// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'channel_option.dart';

part 'notification_channel_preference.g.dart';

@JsonSerializable()
class NotificationChannelPreference {
  const NotificationChannelPreference({
    required this.channel,
    required this.enabled,
  });

  factory NotificationChannelPreference.fromJson(Map<String, Object?> json) =>
      _$NotificationChannelPreferenceFromJson(json);

  final ChannelOption channel;

  /// true = the customer receives notifications on this channel (no opt-out).
  final bool enabled;

  Map<String, Object?> toJson() => _$NotificationChannelPreferenceToJson(this);
}
