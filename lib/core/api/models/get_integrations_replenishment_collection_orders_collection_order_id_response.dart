// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'collection_order.dart';

part 'get_integrations_replenishment_collection_orders_collection_order_id_response.g.dart';

@JsonSerializable()
class GetIntegrationsReplenishmentCollectionOrdersCollectionOrderIdResponse {
  const GetIntegrationsReplenishmentCollectionOrdersCollectionOrderIdResponse({
    this.data,
  });

  factory GetIntegrationsReplenishmentCollectionOrdersCollectionOrderIdResponse.fromJson(
    Map<String, Object?> json,
  ) =>
      _$GetIntegrationsReplenishmentCollectionOrdersCollectionOrderIdResponseFromJson(
        json,
      );

  final CollectionOrder? data;

  Map<String, Object?> toJson() =>
      _$GetIntegrationsReplenishmentCollectionOrdersCollectionOrderIdResponseToJson(
        this,
      );
}
