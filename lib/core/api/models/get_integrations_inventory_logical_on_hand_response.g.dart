// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_integrations_inventory_logical_on_hand_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIntegrationsInventoryLogicalOnHandResponse
_$GetIntegrationsInventoryLogicalOnHandResponseFromJson(
  Map<String, dynamic> json,
) => GetIntegrationsInventoryLogicalOnHandResponse(
  data: (json['data'] as List<dynamic>)
      .map((e) => Data.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetIntegrationsInventoryLogicalOnHandResponseToJson(
  GetIntegrationsInventoryLogicalOnHandResponse instance,
) => <String, dynamic>{'data': instance.data};
