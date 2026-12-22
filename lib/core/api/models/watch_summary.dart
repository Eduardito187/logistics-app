// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'next_stop.dart';

part 'watch_summary.g.dart';

@JsonSerializable()
class WatchSummary {
  const WatchSummary({
    required this.hasRoute,
    required this.vehiclePlate,
    required this.stopNumber,
    required this.stopsTotal,
    required this.stopsRemaining,
    required this.nextStop,
    required this.offRoute,
    required this.unreadNotifications,
  });

  factory WatchSummary.fromJson(Map<String, Object?> json) =>
      _$WatchSummaryFromJson(json);

  /// Whether the crew member has a route for the day.
  @JsonKey(name: 'has_route')
  final bool hasRoute;

  /// Plate of the vehicle of the day (never a UUID). Null if no crew/vehicle.
  @JsonKey(name: 'vehicle_plate')
  final String? vehiclePlate;

  /// N in "stop N of M": attended (delivered + failed) + 1, capped to stops_total; a closed route reports stops_total. Null when there is no route.
  @JsonKey(name: 'stop_number')
  final int? stopNumber;

  /// M - total real stops (item-by-item, stale-hidden). Null when there is no route.
  @JsonKey(name: 'stops_total')
  final int? stopsTotal;

  /// Pending stops left. Null when there is no route.
  @JsonKey(name: 'stops_remaining')
  final int? stopsRemaining;

  /// The current (next pending) stop, or null when the route has no pending stops.
  @JsonKey(name: 'next_stop')
  final NextStop? nextStop;

  /// Off-route flag from the ETA engine; null when there are no vehicle positions (standalone without GPS) or the engine is unavailable.
  @JsonKey(name: 'off_route')
  final bool? offRoute;

  /// Unread inbox messages for the authenticated user.
  @JsonKey(name: 'unread_notifications')
  final int unreadNotifications;

  Map<String, Object?> toJson() => _$WatchSummaryToJson(this);
}
