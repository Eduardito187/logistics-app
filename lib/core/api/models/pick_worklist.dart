// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'lines4.dart';
import 'pick_worklist_status.dart';
import 'summary2.dart';

part 'pick_worklist.g.dart';

/// Lista de picking de un envio (OLA 3.2). Renglones por bulto con su ubicacion.
@JsonSerializable()
class PickWorklist {
  const PickWorklist({
    this.id,
    this.shipmentId,
    this.nodeId,
    this.status,
    this.openedAt,
    this.closedAt,
    this.summary,
    this.lines,
  });

  factory PickWorklist.fromJson(Map<String, Object?> json) =>
      _$PickWorklistFromJson(json);

  final String? id;
  @JsonKey(name: 'shipment_id')
  final String? shipmentId;
  @JsonKey(name: 'node_id')
  final String? nodeId;
  final PickWorklistStatus? status;
  @JsonKey(name: 'opened_at')
  final DateTime? openedAt;
  @JsonKey(name: 'closed_at')
  final DateTime? closedAt;
  final Summary2? summary;
  final List<Lines4>? lines;

  Map<String, Object?> toJson() => _$PickWorklistToJson(this);
}
