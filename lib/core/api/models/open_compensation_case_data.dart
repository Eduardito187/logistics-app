// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'open_compensation_case_data.g.dart';

@JsonSerializable()
class OpenCompensationCaseData {
  const OpenCompensationCaseData({this.accepted, this.trigger, this.scope});

  factory OpenCompensationCaseData.fromJson(Map<String, Object?> json) =>
      _$OpenCompensationCaseDataFromJson(json);

  final bool? accepted;
  final String? trigger;
  final String? scope;

  Map<String, Object?> toJson() => _$OpenCompensationCaseDataToJson(this);
}
