// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_app_warehouse_put_away_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostAppWarehousePutAwayResponse _$PostAppWarehousePutAwayResponseFromJson(
  Map<String, dynamic> json,
) => PostAppWarehousePutAwayResponse(
  data: json['data'] == null
      ? null
      : PutAwayScannedStockData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PostAppWarehousePutAwayResponseToJson(
  PostAppWarehousePutAwayResponse instance,
) => <String, dynamic>{'data': instance.data};
