// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_app_warehouse_picks_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostAppWarehousePicksResponse _$PostAppWarehousePicksResponseFromJson(
  Map<String, dynamic> json,
) => PostAppWarehousePicksResponse(
  data: json['data'] == null
      ? null
      : ReserveWarehousePickData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PostAppWarehousePicksResponseToJson(
  PostAppWarehousePicksResponse instance,
) => <String, dynamic>{'data': instance.data};
