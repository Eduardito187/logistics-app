// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'upload_service_order_photo_data.dart';

part 'post_app_service_orders_service_order_id_photos_response.g.dart';

@JsonSerializable()
class PostAppServiceOrdersServiceOrderIdPhotosResponse {
  const PostAppServiceOrdersServiceOrderIdPhotosResponse({required this.data});

  factory PostAppServiceOrdersServiceOrderIdPhotosResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostAppServiceOrdersServiceOrderIdPhotosResponseFromJson(json);

  final UploadServiceOrderPhotoData data;

  Map<String, Object?> toJson() =>
      _$PostAppServiceOrdersServiceOrderIdPhotosResponseToJson(this);
}
