// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'manual_lines.dart';
import 'open_compensation_case_request_scope.dart';
import 'open_compensation_case_request_trigger.dart';

part 'open_compensation_case_request.g.dart';

@JsonSerializable()
class OpenCompensationCaseRequest {
  const OpenCompensationCaseRequest({
    required this.trigger,
    required this.scope,
    this.shipmentId,
    this.orderReference,
    this.sourceEventId,
    this.idempotencyKey,
    this.affectedSkus,
    this.manualBaseCents,
    this.manualLines,
    this.proposedBy,
    this.ownership,
    this.driverId,
    this.vehicleId,
    this.originNodeId,
  });

  factory OpenCompensationCaseRequest.fromJson(Map<String, Object?> json) =>
      _$OpenCompensationCaseRequestFromJson(json);

  final OpenCompensationCaseRequestTrigger trigger;
  final OpenCompensationCaseRequestScope scope;
  @JsonKey(name: 'shipment_id')
  final String? shipmentId;
  @JsonKey(name: 'order_reference')
  final String? orderReference;
  @JsonKey(name: 'source_event_id')
  final String? sourceEventId;
  @JsonKey(name: 'idempotency_key')
  final String? idempotencyKey;
  @JsonKey(name: 'affected_skus')
  final List<String>? affectedSkus;
  @JsonKey(name: 'manual_base_cents')
  final int? manualBaseCents;
  @JsonKey(name: 'manual_lines')
  final List<ManualLines>? manualLines;
  @JsonKey(name: 'proposed_by')
  final String? proposedBy;
  final String? ownership;
  @JsonKey(name: 'driver_id')
  final String? driverId;
  @JsonKey(name: 'vehicle_id')
  final String? vehicleId;
  @JsonKey(name: 'origin_node_id')
  final String? originNodeId;

  Map<String, Object?> toJson() => _$OpenCompensationCaseRequestToJson(this);
}
