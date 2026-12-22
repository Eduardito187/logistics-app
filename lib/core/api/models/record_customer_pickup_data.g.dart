// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_customer_pickup_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordCustomerPickupData _$RecordCustomerPickupDataFromJson(
  Map<String, dynamic> json,
) => RecordCustomerPickupData(
  shipmentId: json['shipment_id'] as String,
  status: json['status'] as String,
  balance: json['balance'] == null
      ? null
      : ShipmentBalance.fromJson(json['balance'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RecordCustomerPickupDataToJson(
  RecordCustomerPickupData instance,
) => <String, dynamic>{
  'shipment_id': instance.shipmentId,
  'status': instance.status,
  'balance': instance.balance,
};
