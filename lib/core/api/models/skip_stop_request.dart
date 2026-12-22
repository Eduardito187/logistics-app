// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'skip_stop_request.g.dart';

@JsonSerializable()
class SkipStopRequest {
  const SkipStopRequest({required this.occurredAt, this.reason});

  factory SkipStopRequest.fromJson(Map<String, Object?> json) =>
      _$SkipStopRequestFromJson(json);

  /// When the driver decided to skip (device clock)
  @JsonKey(name: 'occurred_at')
  final DateTime occurredAt;

  /// Optional reason for skipping
  final String? reason;

  Map<String, Object?> toJson() => _$SkipStopRequestToJson(this);
}
