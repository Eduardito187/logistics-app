// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'plan_execution_status.dart';
import 'plan_origin_node.dart';
import 'plan_status.dart';
import 'planned_stop.dart';
import 'route_geometry.dart';

part 'plan.g.dart';

@JsonSerializable()
class Plan {
  const Plan({
    required this.id,
    required this.planDate,
    required this.vehicleId,
    required this.status,
    required this.stops,
    this.originNode,
    this.distanceKm,
    this.durationMinutes,
    this.plate,
    this.driverName,
    this.executionStatus,
    this.routeGeometry,
  });

  factory Plan.fromJson(Map<String, Object?> json) => _$PlanFromJson(json);

  @JsonKey(name: 'origin_node')
  final PlanOriginNode? originNode;

  /// Total of the stored route geometry. Null until it is computed.
  @JsonKey(name: 'distance_km')
  final double? distanceKm;
  @JsonKey(name: 'duration_minutes')
  final int? durationMinutes;

  /// Plate of the plan's truck (Fleet). Null if unknown.
  final String? plate;

  /// Driver of the truck for the plan date (route driver if dispatched, else the crew assembled for that truck and day). Null if no crew is assigned.
  @JsonKey(name: 'driver_name')
  final String? driverName;
  final String id;
  @JsonKey(name: 'plan_date')
  final DateTime planDate;
  @JsonKey(name: 'vehicle_id')
  final String vehicleId;
  final PlanStatus status;

  /// Execution state of the plan's route of the day (stable UI enum): NOT_STARTED (route assembled but not started), IN_PROGRESS (en route, or suspended) or COMPLETED (closed). Null when the route has not been assembled yet. The execution state lives in the driver route, not in the plan itself.
  @JsonKey(name: 'execution_status')
  final PlanExecutionStatus? executionStatus;
  final List<PlannedStop> stops;

  /// Street-level route geometry computed server-side and persisted with the plan, so the map draws it without depending on the browser. Null until the routing run computes it.
  @JsonKey(name: 'route_geometry')
  final RouteGeometry? routeGeometry;

  Map<String, Object?> toJson() => _$PlanToJson(this);
}
