// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'collection_order.dart';
import 'list_meta.dart';

part 'get_integrations_replenishment_collection_orders_response.g.dart';

@JsonSerializable()
class GetIntegrationsReplenishmentCollectionOrdersResponse {
  const GetIntegrationsReplenishmentCollectionOrdersResponse({
    required this.data,
    this.meta,
  });

  factory GetIntegrationsReplenishmentCollectionOrdersResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetIntegrationsReplenishmentCollectionOrdersResponseFromJson(json);

  final List<CollectionOrder> data;
  final ListMeta? meta;

  Map<String, Object?> toJson() =>
      _$GetIntegrationsReplenishmentCollectionOrdersResponseToJson(this);
}
