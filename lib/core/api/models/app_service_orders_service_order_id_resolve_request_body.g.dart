// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_service_orders_service_order_id_resolve_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppServiceOrdersServiceOrderIdResolveRequestBody
_$AppServiceOrdersServiceOrderIdResolveRequestBodyFromJson(
  Map<String, dynamic> json,
) => AppServiceOrdersServiceOrderIdResolveRequestBody(
  photoUrls: (json['photo_urls'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  checklist: (json['checklist'] as List<dynamic>?)
      ?.map((e) => Checklist.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AppServiceOrdersServiceOrderIdResolveRequestBodyToJson(
  AppServiceOrdersServiceOrderIdResolveRequestBody instance,
) => <String, dynamic>{
  'photo_urls': instance.photoUrls,
  'checklist': instance.checklist,
};
