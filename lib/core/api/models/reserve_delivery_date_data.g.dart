// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reserve_delivery_date_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReserveDeliveryDateData _$ReserveDeliveryDateDataFromJson(
  Map<String, dynamic> json,
) => ReserveDeliveryDateData(
  shipmentId: json['shipment_id'] as String?,
  deliveryDate: json['delivery_date'] == null
      ? null
      : DateTime.parse(json['delivery_date'] as String),
  slotSource: json['slot_source'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$ReserveDeliveryDateDataToJson(
  ReserveDeliveryDateData instance,
) => <String, dynamic>{
  'shipment_id': instance.shipmentId,
  'delivery_date': instance.deliveryDate?.toIso8601String(),
  'slot_source': instance.slotSource,
  'status': instance.status,
};
