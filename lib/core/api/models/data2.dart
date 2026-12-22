// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'result.dart';
import 'problem.dart';

part 'data2.g.dart';

@JsonSerializable()
class Data2 {
  const Data2({
    required this.index,
    required this.idempotencyKey,
    required this.kind,
    required this.result,
    this.shipmentId,
    this.problem,
  });

  factory Data2.fromJson(Map<String, Object?> json) => _$Data2FromJson(json);

  final int index;
  @JsonKey(name: 'idempotency_key')
  final String idempotencyKey;
  final String kind;
  @JsonKey(name: 'shipment_id')
  final String? shipmentId;
  final Result result;
  final Problem? problem;

  Map<String, Object?> toJson() => _$Data2ToJson(this);
}
