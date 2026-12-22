// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_app_shipments_shipment_legs_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAppShipmentsShipmentLegsResponse
_$GetAppShipmentsShipmentLegsResponseFromJson(Map<String, dynamic> json) =>
    GetAppShipmentsShipmentLegsResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => ShipmentItineraryLeg.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: Meta.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetAppShipmentsShipmentLegsResponseToJson(
  GetAppShipmentsShipmentLegsResponse instance,
) => <String, dynamic>{'data': instance.data, 'meta': instance.meta};
