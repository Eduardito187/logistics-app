// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_tracking.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicTracking _$PublicTrackingFromJson(Map<String, dynamic> json) =>
    PublicTracking(
      status: VisibleStatus.fromJson(json['status'] as String),
      remainingStops: (json['remaining_stops'] as num).toInt(),
      routePosition: (json['route_position'] as num?)?.toInt(),
      eta: json['eta'] == null ? null : DateTime.parse(json['eta'] as String),
      lastPosition: json['last_position'] == null
          ? null
          : TruckPosition.fromJson(
              json['last_position'] as Map<String, dynamic>,
            ),
      positionIsLive: json['position_is_live'] as bool?,
      stopsMessage: json['stops_message'] as String,
      atStoreAt: json['at_store_at'] == null
          ? null
          : DateTime.parse(json['at_store_at'] as String),
      readyForPickup: json['ready_for_pickup'] as bool?,
      statusLabel: json['status_label'] as String?,
      etaWindow: json['eta_window'] == null
          ? null
          : PublicTrackingEtaWindow.fromJson(
              json['eta_window'] as Map<String, dynamic>,
            ),
      etaSource: json['eta_source'] == null
          ? null
          : PublicTrackingEtaSource.fromJson(json['eta_source'] as String?),
    );

Map<String, dynamic> _$PublicTrackingToJson(PublicTracking instance) =>
    <String, dynamic>{
      'status': instance.status,
      'remaining_stops': instance.remainingStops,
      'route_position': instance.routePosition,
      'eta': instance.eta?.toIso8601String(),
      'last_position': instance.lastPosition,
      'position_is_live': instance.positionIsLive,
      'stops_message': instance.stopsMessage,
      'at_store_at': instance.atStoreAt?.toIso8601String(),
      'ready_for_pickup': instance.readyForPickup,
      'status_label': instance.statusLabel,
      'eta_window': instance.etaWindow,
      'eta_source': instance.etaSource,
    };
