// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_integrations_replenishment_collection_orders_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIntegrationsReplenishmentCollectionOrdersResponse
_$GetIntegrationsReplenishmentCollectionOrdersResponseFromJson(
  Map<String, dynamic> json,
) => GetIntegrationsReplenishmentCollectionOrdersResponse(
  data: (json['data'] as List<dynamic>)
      .map((e) => CollectionOrder.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: json['meta'] == null
      ? null
      : ListMeta.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic>
_$GetIntegrationsReplenishmentCollectionOrdersResponseToJson(
  GetIntegrationsReplenishmentCollectionOrdersResponse instance,
) => <String, dynamic>{'data': instance.data, 'meta': instance.meta};
