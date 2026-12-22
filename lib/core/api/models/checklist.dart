// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'checklist.g.dart';

@JsonSerializable()
class Checklist {
  const Checklist({required this.label, required this.passed, this.note});

  factory Checklist.fromJson(Map<String, Object?> json) =>
      _$ChecklistFromJson(json);

  final String label;
  final bool passed;
  final String? note;

  Map<String, Object?> toJson() => _$ChecklistToJson(this);
}
