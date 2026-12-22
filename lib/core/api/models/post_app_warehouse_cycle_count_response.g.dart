// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_app_warehouse_cycle_count_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostAppWarehouseCycleCountResponse _$PostAppWarehouseCycleCountResponseFromJson(
  Map<String, dynamic> json,
) => PostAppWarehouseCycleCountResponse(
  data: json['data'] == null
      ? null
      : RecordWarehouseCycleCountData.fromJson(
          json['data'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$PostAppWarehouseCycleCountResponseToJson(
  PostAppWarehouseCycleCountResponse instance,
) => <String, dynamic>{'data': instance.data};
