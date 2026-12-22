// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_integrations_replenishment_collection_orders_collection_order_id_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIntegrationsReplenishmentCollectionOrdersCollectionOrderIdResponse
_$GetIntegrationsReplenishmentCollectionOrdersCollectionOrderIdResponseFromJson(
  Map<String, dynamic> json,
) => GetIntegrationsReplenishmentCollectionOrdersCollectionOrderIdResponse(
  data: json['data'] == null
      ? null
      : CollectionOrder.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic>
_$GetIntegrationsReplenishmentCollectionOrdersCollectionOrderIdResponseToJson(
  GetIntegrationsReplenishmentCollectionOrdersCollectionOrderIdResponse
  instance,
) => <String, dynamic>{'data': instance.data};
