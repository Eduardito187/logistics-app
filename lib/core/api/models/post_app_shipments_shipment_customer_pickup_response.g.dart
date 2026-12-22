// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_app_shipments_shipment_customer_pickup_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostAppShipmentsShipmentCustomerPickupResponse
_$PostAppShipmentsShipmentCustomerPickupResponseFromJson(
  Map<String, dynamic> json,
) => PostAppShipmentsShipmentCustomerPickupResponse(
  data: json['data'] == null
      ? null
      : RecordCustomerPickupData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PostAppShipmentsShipmentCustomerPickupResponseToJson(
  PostAppShipmentsShipmentCustomerPickupResponse instance,
) => <String, dynamic>{'data': instance.data};
