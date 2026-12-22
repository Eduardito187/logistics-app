// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'summary2.g.dart';

@JsonSerializable()
class Summary2 {
  const Summary2({
    this.total,
    this.picked,
    this.pendingPick,
    this.delivered,
    this.pendingDelivery,
  });

  factory Summary2.fromJson(Map<String, Object?> json) =>
      _$Summary2FromJson(json);

  final int? total;
  final int? picked;
  @JsonKey(name: 'pending_pick')
  final int? pendingPick;
  final int? delivered;
  @JsonKey(name: 'pending_delivery')
  final int? pendingDelivery;

  Map<String, Object?> toJson() => _$Summary2ToJson(this);
}
