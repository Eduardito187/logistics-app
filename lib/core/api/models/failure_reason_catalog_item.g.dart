// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'failure_reason_catalog_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FailureReasonCatalogItem _$FailureReasonCatalogItemFromJson(
  Map<String, dynamic> json,
) => FailureReasonCatalogItem(
  code: json['code'] as String,
  label: json['label'] as String,
  active: json['active'] as bool,
  requiresPhoto: json['requires_photo'] as bool,
  requiresNote: json['requires_note'] as bool,
  sortOrder: (json['sort_order'] as num).toInt(),
  noteLabel: json['note_label'] as String?,
  allowedResolutions: (json['allowed_resolutions'] as List<dynamic>?)
      ?.map((e) => FailureResolution.fromJson(e as String))
      .toList(),
  defaultResolution: json['default_resolution'] == null
      ? null
      : FailureResolution.fromJson(json['default_resolution'] as String),
);

Map<String, dynamic> _$FailureReasonCatalogItemToJson(
  FailureReasonCatalogItem instance,
) => <String, dynamic>{
  'code': instance.code,
  'label': instance.label,
  'active': instance.active,
  'requires_photo': instance.requiresPhoto,
  'requires_note': instance.requiresNote,
  'note_label': instance.noteLabel,
  'sort_order': instance.sortOrder,
  'allowed_resolutions': instance.allowedResolutions,
  'default_resolution': instance.defaultResolution,
};
