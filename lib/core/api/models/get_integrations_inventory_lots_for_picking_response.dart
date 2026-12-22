// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'lot.dart';

part 'get_integrations_inventory_lots_for_picking_response.g.dart';

@JsonSerializable()
class GetIntegrationsInventoryLotsForPickingResponse {
  const GetIntegrationsInventoryLotsForPickingResponse({required this.data});

  factory GetIntegrationsInventoryLotsForPickingResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetIntegrationsInventoryLotsForPickingResponseFromJson(json);

  final List<Lot> data;

  Map<String, Object?> toJson() =>
      _$GetIntegrationsInventoryLotsForPickingResponseToJson(this);
}
