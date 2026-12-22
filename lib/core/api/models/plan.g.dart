// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Plan _$PlanFromJson(Map<String, dynamic> json) => Plan(
  id: json['id'] as String,
  planDate: DateTime.parse(json['plan_date'] as String),
  vehicleId: json['vehicle_id'] as String,
  status: PlanStatus.fromJson(json['status'] as String),
  stops: (json['stops'] as List<dynamic>)
      .map((e) => PlannedStop.fromJson(e as Map<String, dynamic>))
      .toList(),
  originNode: json['origin_node'] == null
      ? null
      : PlanOriginNode.fromJson(json['origin_node'] as Map<String, dynamic>),
  distanceKm: (json['distance_km'] as num?)?.toDouble(),
  durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
  plate: json['plate'] as String?,
  driverName: json['driver_name'] as String?,
  executionStatus: json['execution_status'] == null
      ? null
      : PlanExecutionStatus.fromJson(json['execution_status'] as String),
  routeGeometry: json['route_geometry'] == null
      ? null
      : RouteGeometry.fromJson(json['route_geometry'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PlanToJson(Plan instance) => <String, dynamic>{
  'origin_node': instance.originNode,
  'distance_km': instance.distanceKm,
  'duration_minutes': instance.durationMinutes,
  'plate': instance.plate,
  'driver_name': instance.driverName,
  'id': instance.id,
  'plan_date': instance.planDate.toIso8601String(),
  'vehicle_id': instance.vehicleId,
  'status': instance.status,
  'execution_status': instance.executionStatus,
  'stops': instance.stops,
  'route_geometry': instance.routeGeometry,
};
