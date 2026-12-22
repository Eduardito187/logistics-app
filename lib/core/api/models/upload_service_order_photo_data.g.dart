// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_service_order_photo_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UploadServiceOrderPhotoData _$UploadServiceOrderPhotoDataFromJson(
  Map<String, dynamic> json,
) => UploadServiceOrderPhotoData(
  url: json['url'] as String,
  path: json['path'] as String,
  disk: json['disk'] as String,
);

Map<String, dynamic> _$UploadServiceOrderPhotoDataToJson(
  UploadServiceOrderPhotoData instance,
) => <String, dynamic>{
  'url': instance.url,
  'path': instance.path,
  'disk': instance.disk,
};
