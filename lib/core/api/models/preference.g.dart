// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preference.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Preference _$PreferenceFromJson(Map<String, dynamic> json) => Preference(
  kind: json['kind'] as String?,
  from: json['from'] as String?,
  to: json['to'] as String?,
);

Map<String, dynamic> _$PreferenceToJson(Preference instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'from': instance.from,
      'to': instance.to,
    };
