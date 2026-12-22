// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispatch_collection_order_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DispatchCollectionOrderRequest _$DispatchCollectionOrderRequestFromJson(
  Map<String, dynamic> json,
) => DispatchCollectionOrderRequest(
  vehicleId: json['vehicle_id'] as String,
  date: DateTime.parse(json['date'] as String),
);

Map<String, dynamic> _$DispatchCollectionOrderRequestToJson(
  DispatchCollectionOrderRequest instance,
) => <String, dynamic>{
  'vehicle_id': instance.vehicleId,
  'date': instance.date.toIso8601String(),
};
