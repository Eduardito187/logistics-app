// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'compensation_case.g.dart';

@JsonSerializable()
class CompensationCase {
  const CompensationCase({
    this.id,
    this.trigger,
    this.scope,
    this.orderReference,
    this.shipmentId,
    this.status,
    this.approvalLevel,
    this.nominalCents,
    this.effectiveCents,
    this.currency,
    this.effectiveFormatted,
    this.proposedBy,
    this.approvedBy,
    this.reason,
    this.affectedLines,
    this.calculationTrace,
  });

  factory CompensationCase.fromJson(Map<String, Object?> json) =>
      _$CompensationCaseFromJson(json);

  final String? id;
  final String? trigger;
  final String? scope;
  @JsonKey(name: 'order_reference')
  final String? orderReference;
  @JsonKey(name: 'shipment_id')
  final String? shipmentId;
  final String? status;
  @JsonKey(name: 'approval_level')
  final String? approvalLevel;
  @JsonKey(name: 'nominal_cents')
  final int? nominalCents;
  @JsonKey(name: 'effective_cents')
  final int? effectiveCents;
  final String? currency;
  @JsonKey(name: 'effective_formatted')
  final String? effectiveFormatted;
  @JsonKey(name: 'proposed_by')
  final String? proposedBy;
  @JsonKey(name: 'approved_by')
  final String? approvedBy;
  final String? reason;
  @JsonKey(name: 'affected_lines')
  final List<dynamic>? affectedLines;
  @JsonKey(name: 'calculation_trace')
  final List<dynamic>? calculationTrace;

  Map<String, Object?> toJson() => _$CompensationCaseToJson(this);
}
