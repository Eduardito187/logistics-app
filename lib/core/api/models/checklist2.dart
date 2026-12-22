// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'checklist2.g.dart';

@JsonSerializable()
class Checklist2 {
  const Checklist2({this.label, this.passed, this.note});

  factory Checklist2.fromJson(Map<String, Object?> json) =>
      _$Checklist2FromJson(json);

  final String? label;
  final bool? passed;
  final String? note;

  Map<String, Object?> toJson() => _$Checklist2ToJson(this);
}
