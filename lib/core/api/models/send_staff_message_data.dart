// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'send_staff_message_data.g.dart';

@JsonSerializable()
class SendStaffMessageData {
  const SendStaffMessageData({this.id, this.threadId, this.participantCount});

  factory SendStaffMessageData.fromJson(Map<String, Object?> json) =>
      _$SendStaffMessageDataFromJson(json);

  final String? id;
  @JsonKey(name: 'thread_id')
  final String? threadId;
  @JsonKey(name: 'participant_count')
  final int? participantCount;

  Map<String, Object?> toJson() => _$SendStaffMessageDataToJson(this);
}
