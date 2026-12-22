// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'carrier_handoff_hub.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CarrierHandoffHub _$CarrierHandoffHubFromJson(Map<String, dynamic> json) =>
    CarrierHandoffHub(
      nodeId: json['node_id'] as String,
      name: json['name'] as String,
      nodeCode: json['node_code'] as String,
      city: json['city'] as String?,
      carrierId: json['carrier_id'] as String?,
      carrierName: json['carrier_name'] as String?,
    );

Map<String, dynamic> _$CarrierHandoffHubToJson(CarrierHandoffHub instance) =>
    <String, dynamic>{
      'node_id': instance.nodeId,
      'name': instance.name,
      'node_code': instance.nodeCode,
      'city': instance.city,
      'carrier_id': instance.carrierId,
      'carrier_name': instance.carrierName,
    };
