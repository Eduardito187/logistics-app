// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'watch_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WatchSummary _$WatchSummaryFromJson(Map<String, dynamic> json) => WatchSummary(
  hasRoute: json['has_route'] as bool,
  vehiclePlate: json['vehicle_plate'] as String?,
  stopNumber: (json['stop_number'] as num?)?.toInt(),
  stopsTotal: (json['stops_total'] as num?)?.toInt(),
  stopsRemaining: (json['stops_remaining'] as num?)?.toInt(),
  nextStop: json['next_stop'] == null
      ? null
      : NextStop.fromJson(json['next_stop'] as Map<String, dynamic>),
  offRoute: json['off_route'] as bool?,
  unreadNotifications: (json['unread_notifications'] as num).toInt(),
);

Map<String, dynamic> _$WatchSummaryToJson(WatchSummary instance) =>
    <String, dynamic>{
      'has_route': instance.hasRoute,
      'vehicle_plate': instance.vehiclePlate,
      'stop_number': instance.stopNumber,
      'stops_total': instance.stopsTotal,
      'stops_remaining': instance.stopsRemaining,
      'next_stop': instance.nextStop,
      'off_route': instance.offRoute,
      'unread_notifications': instance.unreadNotifications,
    };
