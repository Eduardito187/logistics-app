// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_messages_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppMessagesRequestBody _$AppMessagesRequestBodyFromJson(
  Map<String, dynamic> json,
) => AppMessagesRequestBody(
  body: json['body'] as String,
  threadId: json['thread_id'] as String?,
  audience: json['audience'] == null
      ? null
      : Audience.fromJson(json['audience'] as Map<String, dynamic>),
  title: json['title'] as String?,
  link: json['link'] as String?,
);

Map<String, dynamic> _$AppMessagesRequestBodyToJson(
  AppMessagesRequestBody instance,
) => <String, dynamic>{
  'thread_id': instance.threadId,
  'audience': instance.audience,
  'title': instance.title,
  'body': instance.body,
  'link': instance.link,
};
