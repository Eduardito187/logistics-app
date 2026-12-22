// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'reserve_delivery_date_data.g.dart';

@JsonSerializable()
class ReserveDeliveryDateData {
  const ReserveDeliveryDateData({
    this.shipmentId,
    this.deliveryDate,
    this.slotSource,
    this.status,
  });

  factory ReserveDeliveryDateData.fromJson(Map<String, Object?> json) =>
      _$ReserveDeliveryDateDataFromJson(json);

  @JsonKey(name: 'shipment_id')
  final String? shipmentId;
  @JsonKey(name: 'delivery_date')
  final DateTime? deliveryDate;
  @JsonKey(name: 'slot_source')
  final String? slotSource;
  final String? status;

  Map<String, Object?> toJson() => _$ReserveDeliveryDateDataToJson(this);
}
