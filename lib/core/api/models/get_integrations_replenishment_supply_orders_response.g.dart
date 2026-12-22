// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_integrations_replenishment_supply_orders_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIntegrationsReplenishmentSupplyOrdersResponse
_$GetIntegrationsReplenishmentSupplyOrdersResponseFromJson(
  Map<String, dynamic> json,
) => GetIntegrationsReplenishmentSupplyOrdersResponse(
  data: (json['data'] as List<dynamic>)
      .map((e) => SupplyOrder.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: json['meta'] == null
      ? null
      : ListMeta.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetIntegrationsReplenishmentSupplyOrdersResponseToJson(
  GetIntegrationsReplenishmentSupplyOrdersResponse instance,
) => <String, dynamic>{'data': instance.data, 'meta': instance.meta};
