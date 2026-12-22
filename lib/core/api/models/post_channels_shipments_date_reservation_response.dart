// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'reserve_delivery_date_data.dart';

part 'post_channels_shipments_date_reservation_response.g.dart';

@JsonSerializable()
class PostChannelsShipmentsDateReservationResponse {
  const PostChannelsShipmentsDateReservationResponse({this.data});

  factory PostChannelsShipmentsDateReservationResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostChannelsShipmentsDateReservationResponseFromJson(json);

  final ReserveDeliveryDateData? data;

  Map<String, Object?> toJson() =>
      _$PostChannelsShipmentsDateReservationResponseToJson(this);
}
