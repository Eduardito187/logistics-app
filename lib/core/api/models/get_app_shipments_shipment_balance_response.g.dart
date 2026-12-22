// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_app_shipments_shipment_balance_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAppShipmentsShipmentBalanceResponse
_$GetAppShipmentsShipmentBalanceResponseFromJson(Map<String, dynamic> json) =>
    GetAppShipmentsShipmentBalanceResponse(
      data: json['data'] == null
          ? null
          : ShipmentBalance.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetAppShipmentsShipmentBalanceResponseToJson(
  GetAppShipmentsShipmentBalanceResponse instance,
) => <String, dynamic>{'data': instance.data};
