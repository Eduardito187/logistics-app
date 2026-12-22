// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'audience.dart';

part 'app_messages_request_body.g.dart';

@JsonSerializable()
class AppMessagesRequestBody {
  const AppMessagesRequestBody({
    required this.body,
    this.threadId,
    this.audience,
    this.title,
    this.link,
  });

  factory AppMessagesRequestBody.fromJson(Map<String, Object?> json) =>
      _$AppMessagesRequestBodyFromJson(json);

  /// Present to continue an existing thread.
  @JsonKey(name: 'thread_id')
  final String? threadId;

  /// Only when starting; ignored if thread_id is present.
  final Audience? audience;
  final String? title;
  final String body;
  final String? link;

  Map<String, Object?> toJson() => _$AppMessagesRequestBodyToJson(this);
}
