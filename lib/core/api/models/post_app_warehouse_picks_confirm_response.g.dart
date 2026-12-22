// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_app_warehouse_picks_confirm_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostAppWarehousePicksConfirmResponse
_$PostAppWarehousePicksConfirmResponseFromJson(Map<String, dynamic> json) =>
    PostAppWarehousePicksConfirmResponse(
      data: json['data'] == null
          ? null
          : ConfirmWarehousePickData.fromJson(
              json['data'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$PostAppWarehousePicksConfirmResponseToJson(
  PostAppWarehousePicksConfirmResponse instance,
) => <String, dynamic>{'data': instance.data};
