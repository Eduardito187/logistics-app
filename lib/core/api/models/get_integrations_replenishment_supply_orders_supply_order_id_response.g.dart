// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_integrations_replenishment_supply_orders_supply_order_id_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIntegrationsReplenishmentSupplyOrdersSupplyOrderIdResponse
_$GetIntegrationsReplenishmentSupplyOrdersSupplyOrderIdResponseFromJson(
  Map<String, dynamic> json,
) => GetIntegrationsReplenishmentSupplyOrdersSupplyOrderIdResponse(
  data: json['data'] == null
      ? null
      : SupplyOrder.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic>
_$GetIntegrationsReplenishmentSupplyOrdersSupplyOrderIdResponseToJson(
  GetIntegrationsReplenishmentSupplyOrdersSupplyOrderIdResponse instance,
) => <String, dynamic>{'data': instance.data};
