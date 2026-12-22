// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'cancel_reason_request.g.dart';

@JsonSerializable()
class CancelReasonRequest {
  const CancelReasonRequest({required this.reason});

  factory CancelReasonRequest.fromJson(Map<String, Object?> json) =>
      _$CancelReasonRequestFromJson(json);

  final String reason;

  Map<String, Object?> toJson() => _$CancelReasonRequestToJson(this);
}
