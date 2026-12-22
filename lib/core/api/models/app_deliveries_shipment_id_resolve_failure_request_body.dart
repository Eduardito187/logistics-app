// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'failure_resolution.dart';

part 'app_deliveries_shipment_id_resolve_failure_request_body.g.dart';

@JsonSerializable()
class AppDeliveriesShipmentIdResolveFailureRequestBody {
  const AppDeliveriesShipmentIdResolveFailureRequestBody({
    required this.resolution,
    this.targetDate,
  });

  factory AppDeliveriesShipmentIdResolveFailureRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$AppDeliveriesShipmentIdResolveFailureRequestBodyFromJson(json);

  final FailureResolution resolution;

  /// Fecha objetivo para la re-entrega (obligatoria si resolution=RESCHEDULED).
  @JsonKey(name: 'target_date')
  final DateTime? targetDate;

  Map<String, Object?> toJson() =>
      _$AppDeliveriesShipmentIdResolveFailureRequestBodyToJson(this);
}
