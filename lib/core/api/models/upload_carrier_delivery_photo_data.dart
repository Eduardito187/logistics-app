// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'upload_carrier_delivery_photo_data.g.dart';

@JsonSerializable()
class UploadCarrierDeliveryPhotoData {
  const UploadCarrierDeliveryPhotoData({this.disk, this.path, this.url});

  factory UploadCarrierDeliveryPhotoData.fromJson(Map<String, Object?> json) =>
      _$UploadCarrierDeliveryPhotoDataFromJson(json);

  final String? disk;
  final String? path;
  final String? url;

  Map<String, Object?> toJson() => _$UploadCarrierDeliveryPhotoDataToJson(this);
}
