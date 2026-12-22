// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'preference.dart';

part 'reserve_delivery_date_request.g.dart';

@JsonSerializable()
class ReserveDeliveryDateRequest {
  const ReserveDeliveryDateRequest({
    required this.shipmentId,
    required this.date,
    this.preference,
    this.serviceLevel,
  });

  factory ReserveDeliveryDateRequest.fromJson(Map<String, Object?> json) =>
      _$ReserveDeliveryDateRequestFromJson(json);

  @JsonKey(name: 'shipment_id')
  final String shipmentId;

  /// Y-m-d.
  final DateTime date;
  final Preference? preference;

  /// Defaults to standard; only pulls the window earlier within the day, never moves the date.
  @JsonKey(name: 'service_level')
  final String? serviceLevel;

  Map<String, Object?> toJson() => _$ReserveDeliveryDateRequestToJson(this);
}
