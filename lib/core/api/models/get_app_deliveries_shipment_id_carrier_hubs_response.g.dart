// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_app_deliveries_shipment_id_carrier_hubs_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAppDeliveriesShipmentIdCarrierHubsResponse
_$GetAppDeliveriesShipmentIdCarrierHubsResponseFromJson(
  Map<String, dynamic> json,
) => GetAppDeliveriesShipmentIdCarrierHubsResponse(
  data: (json['data'] as List<dynamic>)
      .map((e) => CarrierHandoffHub.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: json['meta'] == null
      ? null
      : ListMeta.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetAppDeliveriesShipmentIdCarrierHubsResponseToJson(
  GetAppDeliveriesShipmentIdCarrierHubsResponse instance,
) => <String, dynamic>{'data': instance.data, 'meta': instance.meta};
