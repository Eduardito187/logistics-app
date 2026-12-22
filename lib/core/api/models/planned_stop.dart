// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'delivery_mode.dart';
import 'planned_stop_service_level.dart';
import 'stop_time_window.dart';

part 'planned_stop.g.dart';

@JsonSerializable()
class PlannedStop {
  const PlannedStop({
    required this.id,
    required this.shipmentId,
    required this.sequence,
    required this.loadOrder,
    this.orderReference,
    this.customerName,
    this.shortAddress,
    this.deliveryMode,
    this.unitsTotal,
    this.timeWindow,
    this.address,
    this.etaAt,
    this.etaMinutes,
    this.lane,
    this.serviceLevel = PlannedStopServiceLevel.standard,
    this.priority = 0,
  });

  factory PlannedStop.fromJson(Map<String, Object?> json) =>
      _$PlannedStopFromJson(json);

  /// Delivery service level driving in-day priority.
  @JsonKey(name: 'service_level')
  final PlannedStopServiceLevel serviceLevel;

  /// Numeric priority derived from service_level (standard=0, express=1, same_day=2).
  final int priority;
  @JsonKey(name: 'order_reference')
  final String? orderReference;
  @JsonKey(name: 'customer_name')
  final String? customerName;

  /// Same rule as Shipment.short_address.
  @JsonKey(name: 'short_address')
  final String? shortAddress;
  @JsonKey(name: 'delivery_mode')
  final DeliveryMode? deliveryMode;
  @JsonKey(name: 'units_total')
  final int? unitsTotal;
  @JsonKey(name: 'time_window')
  final StopTimeWindow? timeWindow;
  final String? address;
  final String id;
  @JsonKey(name: 'shipment_id')
  final String shipmentId;

  /// Delivery position, 1-based
  final int sequence;
  @JsonKey(name: 'eta_at')
  final DateTime? etaAt;

  /// Minutes from depot departure
  @JsonKey(name: 'eta_minutes')
  final int? etaMinutes;

  /// Load lane label
  final String? lane;

  /// Loading order (reverse of delivery)
  @JsonKey(name: 'load_order')
  final int loadOrder;

  Map<String, Object?> toJson() => _$PlannedStopToJson(this);
}
