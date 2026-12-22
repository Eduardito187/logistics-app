// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_app_service_orders_service_order_id_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAppServiceOrdersServiceOrderIdResponse
_$GetAppServiceOrdersServiceOrderIdResponseFromJson(
  Map<String, dynamic> json,
) => GetAppServiceOrdersServiceOrderIdResponse(
  data: json['data'] == null
      ? null
      : ServiceOrder.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetAppServiceOrdersServiceOrderIdResponseToJson(
  GetAppServiceOrdersServiceOrderIdResponse instance,
) => <String, dynamic>{'data': instance.data};
