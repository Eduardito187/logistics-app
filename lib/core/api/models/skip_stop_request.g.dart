// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skip_stop_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SkipStopRequest _$SkipStopRequestFromJson(Map<String, dynamic> json) =>
    SkipStopRequest(
      occurredAt: DateTime.parse(json['occurred_at'] as String),
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$SkipStopRequestToJson(SkipStopRequest instance) =>
    <String, dynamic>{
      'occurred_at': instance.occurredAt.toIso8601String(),
      'reason': instance.reason,
    };
