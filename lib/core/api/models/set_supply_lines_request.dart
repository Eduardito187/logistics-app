// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'supply_line.dart';

part 'set_supply_lines_request.g.dart';

@JsonSerializable()
class SetSupplyLinesRequest {
  const SetSupplyLinesRequest({required this.lines});

  factory SetSupplyLinesRequest.fromJson(Map<String, Object?> json) =>
      _$SetSupplyLinesRequestFromJson(json);

  final List<SupplyLine> lines;

  Map<String, Object?> toJson() => _$SetSupplyLinesRequestToJson(this);
}
