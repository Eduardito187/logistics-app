// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'delivery_date.dart';

part 'get_channels_promises_delivery_dates_response.g.dart';

@JsonSerializable()
class GetChannelsPromisesDeliveryDatesResponse {
  const GetChannelsPromisesDeliveryDatesResponse({this.data});

  factory GetChannelsPromisesDeliveryDatesResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetChannelsPromisesDeliveryDatesResponseFromJson(json);

  final List<DeliveryDate>? data;

  Map<String, Object?> toJson() =>
      _$GetChannelsPromisesDeliveryDatesResponseToJson(this);
}
