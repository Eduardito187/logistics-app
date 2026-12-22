// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'supply_order.dart';
import 'list_meta.dart';

part 'get_integrations_replenishment_supply_orders_response.g.dart';

@JsonSerializable()
class GetIntegrationsReplenishmentSupplyOrdersResponse {
  const GetIntegrationsReplenishmentSupplyOrdersResponse({
    required this.data,
    this.meta,
  });

  factory GetIntegrationsReplenishmentSupplyOrdersResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetIntegrationsReplenishmentSupplyOrdersResponseFromJson(json);

  final List<SupplyOrder> data;
  final ListMeta? meta;

  Map<String, Object?> toJson() =>
      _$GetIntegrationsReplenishmentSupplyOrdersResponseToJson(this);
}
