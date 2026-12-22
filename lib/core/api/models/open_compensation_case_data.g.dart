// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_compensation_case_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OpenCompensationCaseData _$OpenCompensationCaseDataFromJson(
  Map<String, dynamic> json,
) => OpenCompensationCaseData(
  accepted: json['accepted'] as bool?,
  trigger: json['trigger'] as String?,
  scope: json['scope'] as String?,
);

Map<String, dynamic> _$OpenCompensationCaseDataToJson(
  OpenCompensationCaseData instance,
) => <String, dynamic>{
  'accepted': instance.accepted,
  'trigger': instance.trigger,
  'scope': instance.scope,
};
