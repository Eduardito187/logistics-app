// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_admin_failure_reasons_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppAdminFailureReasonsRequestBody _$AppAdminFailureReasonsRequestBodyFromJson(
  Map<String, dynamic> json,
) => AppAdminFailureReasonsRequestBody(
  label: json['label'] as String,
  active: json['active'] as bool? ?? true,
  requiresPhoto: json['requires_photo'] as bool? ?? false,
  requiresNote: json['requires_note'] as bool? ?? false,
  sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
  code: json['code'] as String?,
  noteLabel: json['note_label'] as String?,
);

Map<String, dynamic> _$AppAdminFailureReasonsRequestBodyToJson(
  AppAdminFailureReasonsRequestBody instance,
) => <String, dynamic>{
  'label': instance.label,
  'code': instance.code,
  'active': instance.active,
  'requires_photo': instance.requiresPhoto,
  'requires_note': instance.requiresNote,
  'note_label': instance.noteLabel,
  'sort_order': instance.sortOrder,
};
