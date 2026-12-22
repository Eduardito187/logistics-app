// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unskip_stop_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnskipStopRequest _$UnskipStopRequestFromJson(Map<String, dynamic> json) =>
    UnskipStopRequest(
      occurredAt: DateTime.parse(json['occurred_at'] as String),
    );

Map<String, dynamic> _$UnskipStopRequestToJson(UnskipStopRequest instance) =>
    <String, dynamic>{'occurred_at': instance.occurredAt.toIso8601String()};
