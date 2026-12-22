// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_channels_shipments_date_reservation_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostChannelsShipmentsDateReservationResponse
_$PostChannelsShipmentsDateReservationResponseFromJson(
  Map<String, dynamic> json,
) => PostChannelsShipmentsDateReservationResponse(
  data: json['data'] == null
      ? null
      : ReserveDeliveryDateData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PostChannelsShipmentsDateReservationResponseToJson(
  PostChannelsShipmentsDateReservationResponse instance,
) => <String, dynamic>{'data': instance.data};
