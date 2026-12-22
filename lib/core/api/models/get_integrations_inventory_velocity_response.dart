// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'sku_velocity.dart';

part 'get_integrations_inventory_velocity_response.g.dart';

@JsonSerializable()
class GetIntegrationsInventoryVelocityResponse {
  const GetIntegrationsInventoryVelocityResponse({required this.data});

  factory GetIntegrationsInventoryVelocityResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetIntegrationsInventoryVelocityResponseFromJson(json);

  final List<SkuVelocity> data;

  Map<String, Object?> toJson() =>
      _$GetIntegrationsInventoryVelocityResponseToJson(this);
}
