// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'app_admin_failure_reasons_code_request_body.g.dart';

@JsonSerializable()
class AppAdminFailureReasonsCodeRequestBody {
  const AppAdminFailureReasonsCodeRequestBody({
    this.label,
    this.active,
    this.requiresPhoto,
    this.requiresNote,
    this.noteLabel,
    this.sortOrder,
  });

  factory AppAdminFailureReasonsCodeRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$AppAdminFailureReasonsCodeRequestBodyFromJson(json);

  final String? label;
  final bool? active;
  @JsonKey(name: 'requires_photo')
  final bool? requiresPhoto;
  @JsonKey(name: 'requires_note')
  final bool? requiresNote;
  @JsonKey(name: 'note_label')
  final String? noteLabel;
  @JsonKey(name: 'sort_order')
  final int? sortOrder;

  Map<String, Object?> toJson() =>
      _$AppAdminFailureReasonsCodeRequestBodyToJson(this);
}
