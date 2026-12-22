// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checklist.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Checklist _$ChecklistFromJson(Map<String, dynamic> json) => Checklist(
  label: json['label'] as String,
  passed: json['passed'] as bool,
  note: json['note'] as String?,
);

Map<String, dynamic> _$ChecklistToJson(Checklist instance) => <String, dynamic>{
  'label': instance.label,
  'passed': instance.passed,
  'note': instance.note,
};
