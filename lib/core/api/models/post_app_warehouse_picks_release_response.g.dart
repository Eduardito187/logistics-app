// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_app_warehouse_picks_release_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostAppWarehousePicksReleaseResponse
_$PostAppWarehousePicksReleaseResponseFromJson(Map<String, dynamic> json) =>
    PostAppWarehousePicksReleaseResponse(
      data: json['data'] == null
          ? null
          : ReleaseWarehousePickData.fromJson(
              json['data'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$PostAppWarehousePicksReleaseResponseToJson(
  PostAppWarehousePicksReleaseResponse instance,
) => <String, dynamic>{'data': instance.data};
