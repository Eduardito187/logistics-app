// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'put_app_shipments_shipment_service_level_response.g.dart';

@JsonSerializable()
class PutAppShipmentsShipmentServiceLevelResponse {
  const PutAppShipmentsShipmentServiceLevelResponse({this.data});

  factory PutAppShipmentsShipmentServiceLevelResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PutAppShipmentsShipmentServiceLevelResponseFromJson(json);

  final dynamic data;

  Map<String, Object?> toJson() =>
      _$PutAppShipmentsShipmentServiceLevelResponseToJson(this);
}
