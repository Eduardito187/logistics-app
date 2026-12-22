// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'app_admin_failure_reasons_request_body.g.dart';

@JsonSerializable()
class AppAdminFailureReasonsRequestBody {
  const AppAdminFailureReasonsRequestBody({
    required this.label,
    this.active = true,
    this.requiresPhoto = false,
    this.requiresNote = false,
    this.sortOrder = 0,
    this.code,
    this.noteLabel,
  });

  factory AppAdminFailureReasonsRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$AppAdminFailureReasonsRequestBodyFromJson(json);

  final String label;

  /// Optional; derived from label if omitted.
  final String? code;
  final bool active;
  @JsonKey(name: 'requires_photo')
  final bool requiresPhoto;
  @JsonKey(name: 'requires_note')
  final bool requiresNote;
  @JsonKey(name: 'note_label')
  final String? noteLabel;
  @JsonKey(name: 'sort_order')
  final int sortOrder;

  Map<String, Object?> toJson() =>
      _$AppAdminFailureReasonsRequestBodyToJson(this);
}
