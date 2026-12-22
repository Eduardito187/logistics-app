// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'service_level.dart';

part 'app_shipments_shipment_service_level_request_body.g.dart';

@JsonSerializable()
class AppShipmentsShipmentServiceLevelRequestBody {
  const AppShipmentsShipmentServiceLevelRequestBody({
    required this.serviceLevel,
    this.slaMinutes,
  });

  factory AppShipmentsShipmentServiceLevelRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$AppShipmentsShipmentServiceLevelRequestBodyFromJson(json);

  @JsonKey(name: 'service_level')
  final ServiceLevel serviceLevel;
  @JsonKey(name: 'sla_minutes')
  final int? slaMinutes;

  Map<String, Object?> toJson() =>
      _$AppShipmentsShipmentServiceLevelRequestBodyToJson(this);
}
