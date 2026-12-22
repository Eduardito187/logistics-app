// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checklist2.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Checklist2 _$Checklist2FromJson(Map<String, dynamic> json) => Checklist2(
  label: json['label'] as String?,
  passed: json['passed'] as bool?,
  note: json['note'] as String?,
);

Map<String, dynamic> _$Checklist2ToJson(Checklist2 instance) =>
    <String, dynamic>{
      'label': instance.label,
      'passed': instance.passed,
      'note': instance.note,
    };
