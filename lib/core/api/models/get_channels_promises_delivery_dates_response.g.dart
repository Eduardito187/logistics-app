// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_channels_promises_delivery_dates_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetChannelsPromisesDeliveryDatesResponse
_$GetChannelsPromisesDeliveryDatesResponseFromJson(Map<String, dynamic> json) =>
    GetChannelsPromisesDeliveryDatesResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => DeliveryDate.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetChannelsPromisesDeliveryDatesResponseToJson(
  GetChannelsPromisesDeliveryDatesResponse instance,
) => <String, dynamic>{'data': instance.data};
