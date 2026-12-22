// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'unskip_stop_request.g.dart';

@JsonSerializable()
class UnskipStopRequest {
  const UnskipStopRequest({required this.occurredAt});

  factory UnskipStopRequest.fromJson(Map<String, Object?> json) =>
      _$UnskipStopRequestFromJson(json);

  /// When the driver decided to unskip (device clock)
  @JsonKey(name: 'occurred_at')
  final DateTime occurredAt;

  Map<String, Object?> toJson() => _$UnskipStopRequestToJson(this);
}
