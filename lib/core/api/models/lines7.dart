// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'qc_outcome.dart';

part 'lines7.g.dart';

@JsonSerializable()
class Lines7 {
  const Lines7({
    required this.sku,
    required this.accepted,
    required this.rejected,
    required this.damaged,
    required this.qcOutcome,
  });

  factory Lines7.fromJson(Map<String, Object?> json) => _$Lines7FromJson(json);

  final String sku;
  final int accepted;
  final int rejected;
  final int damaged;
  @JsonKey(name: 'qc_outcome')
  final QcOutcome qcOutcome;

  Map<String, Object?> toJson() => _$Lines7ToJson(this);
}
