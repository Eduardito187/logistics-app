// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_integrations_inventory_velocity_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIntegrationsInventoryVelocityResponse
_$GetIntegrationsInventoryVelocityResponseFromJson(Map<String, dynamic> json) =>
    GetIntegrationsInventoryVelocityResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => SkuVelocity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetIntegrationsInventoryVelocityResponseToJson(
  GetIntegrationsInventoryVelocityResponse instance,
) => <String, dynamic>{'data': instance.data};
