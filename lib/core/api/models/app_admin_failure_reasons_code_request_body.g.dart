// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_admin_failure_reasons_code_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppAdminFailureReasonsCodeRequestBody
_$AppAdminFailureReasonsCodeRequestBodyFromJson(Map<String, dynamic> json) =>
    AppAdminFailureReasonsCodeRequestBody(
      label: json['label'] as String?,
      active: json['active'] as bool?,
      requiresPhoto: json['requires_photo'] as bool?,
      requiresNote: json['requires_note'] as bool?,
      noteLabel: json['note_label'] as String?,
      sortOrder: (json['sort_order'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AppAdminFailureReasonsCodeRequestBodyToJson(
  AppAdminFailureReasonsCodeRequestBody instance,
) => <String, dynamic>{
  'label': instance.label,
  'active': instance.active,
  'requires_photo': instance.requiresPhoto,
  'requires_note': instance.requiresNote,
  'note_label': instance.noteLabel,
  'sort_order': instance.sortOrder,
};
