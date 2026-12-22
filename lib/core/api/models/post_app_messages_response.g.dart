// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_app_messages_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostAppMessagesResponse _$PostAppMessagesResponseFromJson(
  Map<String, dynamic> json,
) => PostAppMessagesResponse(
  data: json['data'] == null
      ? null
      : SendStaffMessageData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PostAppMessagesResponseToJson(
  PostAppMessagesResponse instance,
) => <String, dynamic>{'data': instance.data};
