// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_integrations_inventory_lots_for_picking_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIntegrationsInventoryLotsForPickingResponse
_$GetIntegrationsInventoryLotsForPickingResponseFromJson(
  Map<String, dynamic> json,
) => GetIntegrationsInventoryLotsForPickingResponse(
  data: (json['data'] as List<dynamic>)
      .map((e) => Lot.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetIntegrationsInventoryLotsForPickingResponseToJson(
  GetIntegrationsInventoryLotsForPickingResponse instance,
) => <String, dynamic>{'data': instance.data};
