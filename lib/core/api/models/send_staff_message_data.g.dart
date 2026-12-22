// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_staff_message_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendStaffMessageData _$SendStaffMessageDataFromJson(
  Map<String, dynamic> json,
) => SendStaffMessageData(
  id: json['id'] as String?,
  threadId: json['thread_id'] as String?,
  participantCount: (json['participant_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$SendStaffMessageDataToJson(
  SendStaffMessageData instance,
) => <String, dynamic>{
  'id': instance.id,
  'thread_id': instance.threadId,
  'participant_count': instance.participantCount,
};
