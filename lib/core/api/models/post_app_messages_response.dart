// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'send_staff_message_data.dart';

part 'post_app_messages_response.g.dart';

@JsonSerializable()
class PostAppMessagesResponse {
  const PostAppMessagesResponse({this.data});

  factory PostAppMessagesResponse.fromJson(Map<String, Object?> json) =>
      _$PostAppMessagesResponseFromJson(json);

  final SendStaffMessageData? data;

  Map<String, Object?> toJson() => _$PostAppMessagesResponseToJson(this);
}
