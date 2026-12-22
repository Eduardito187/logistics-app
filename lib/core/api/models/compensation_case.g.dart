// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compensation_case.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompensationCase _$CompensationCaseFromJson(Map<String, dynamic> json) =>
    CompensationCase(
      id: json['id'] as String?,
      trigger: json['trigger'] as String?,
      scope: json['scope'] as String?,
      orderReference: json['order_reference'] as String?,
      shipmentId: json['shipment_id'] as String?,
      status: json['status'] as String?,
      approvalLevel: json['approval_level'] as String?,
      nominalCents: (json['nominal_cents'] as num?)?.toInt(),
      effectiveCents: (json['effective_cents'] as num?)?.toInt(),
      currency: json['currency'] as String?,
      effectiveFormatted: json['effective_formatted'] as String?,
      proposedBy: json['proposed_by'] as String?,
      approvedBy: json['approved_by'] as String?,
      reason: json['reason'] as String?,
      affectedLines: json['affected_lines'] as List<dynamic>?,
      calculationTrace: json['calculation_trace'] as List<dynamic>?,
    );

Map<String, dynamic> _$CompensationCaseToJson(CompensationCase instance) =>
    <String, dynamic>{
      'id': instance.id,
      'trigger': instance.trigger,
      'scope': instance.scope,
      'order_reference': instance.orderReference,
      'shipment_id': instance.shipmentId,
      'status': instance.status,
      'approval_level': instance.approvalLevel,
      'nominal_cents': instance.nominalCents,
      'effective_cents': instance.effectiveCents,
      'currency': instance.currency,
      'effective_formatted': instance.effectiveFormatted,
      'proposed_by': instance.proposedBy,
      'approved_by': instance.approvedBy,
      'reason': instance.reason,
      'affected_lines': instance.affectedLines,
      'calculation_trace': instance.calculationTrace,
    };
