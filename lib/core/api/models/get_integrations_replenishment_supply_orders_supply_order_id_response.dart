// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'supply_order.dart';

part 'get_integrations_replenishment_supply_orders_supply_order_id_response.g.dart';

@JsonSerializable()
class GetIntegrationsReplenishmentSupplyOrdersSupplyOrderIdResponse {
  const GetIntegrationsReplenishmentSupplyOrdersSupplyOrderIdResponse({
    this.data,
  });

  factory GetIntegrationsReplenishmentSupplyOrdersSupplyOrderIdResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetIntegrationsReplenishmentSupplyOrdersSupplyOrderIdResponseFromJson(
    json,
  );

  final SupplyOrder? data;

  Map<String, Object?> toJson() =>
      _$GetIntegrationsReplenishmentSupplyOrdersSupplyOrderIdResponseToJson(
        this,
      );
}
