// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_app_service_orders_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAppServiceOrdersResponse _$GetAppServiceOrdersResponseFromJson(
  Map<String, dynamic> json,
) => GetAppServiceOrdersResponse(
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => ServiceOrder.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: json['meta'] == null
      ? null
      : ListMeta.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetAppServiceOrdersResponseToJson(
  GetAppServiceOrdersResponse instance,
) => <String, dynamic>{'data': instance.data, 'meta': instance.meta};
