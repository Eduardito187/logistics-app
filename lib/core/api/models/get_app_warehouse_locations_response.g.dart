// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_app_warehouse_locations_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAppWarehouseLocationsResponse _$GetAppWarehouseLocationsResponseFromJson(
  Map<String, dynamic> json,
) => GetAppWarehouseLocationsResponse(
  data: (json['data'] as List<dynamic>)
      .map((e) => WarehouseSkuLocation.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: json['meta'] == null
      ? null
      : ListMeta.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetAppWarehouseLocationsResponseToJson(
  GetAppWarehouseLocationsResponse instance,
) => <String, dynamic>{'data': instance.data, 'meta': instance.meta};
