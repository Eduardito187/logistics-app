// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'upload_service_order_photo_data.g.dart';

@JsonSerializable()
class UploadServiceOrderPhotoData {
  const UploadServiceOrderPhotoData({
    required this.url,
    required this.path,
    required this.disk,
  });

  factory UploadServiceOrderPhotoData.fromJson(Map<String, Object?> json) =>
      _$UploadServiceOrderPhotoDataFromJson(json);

  /// Referencia a usar en resolve.photo_urls (URL pública del disco, o el path si el disco es privado).
  final String url;

  /// Referencia durable relativa al disco.
  final String path;
  final String disk;

  Map<String, Object?> toJson() => _$UploadServiceOrderPhotoDataToJson(this);
}
