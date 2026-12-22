// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'data.dart';

part 'get_integrations_inventory_logical_on_hand_response.g.dart';

@JsonSerializable()
class GetIntegrationsInventoryLogicalOnHandResponse {
  const GetIntegrationsInventoryLogicalOnHandResponse({required this.data});

  factory GetIntegrationsInventoryLogicalOnHandResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetIntegrationsInventoryLogicalOnHandResponseFromJson(json);

  final List<Data> data;

  Map<String, Object?> toJson() =>
      _$GetIntegrationsInventoryLogicalOnHandResponseToJson(this);
}
