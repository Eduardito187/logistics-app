// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pickup_point.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PickupPoint _$PickupPointFromJson(Map<String, dynamic> json) => PickupPoint(
  nodeId: json['node_id'] as String,
  lat: (json['lat'] as num?)?.toDouble(),
  lng: (json['lng'] as num?)?.toDouble(),
  address: json['address'] as String?,
);

Map<String, dynamic> _$PickupPointToJson(PickupPoint instance) =>
    <String, dynamic>{
      'node_id': instance.nodeId,
      'lat': instance.lat,
      'lng': instance.lng,
      'address': instance.address,
    };
