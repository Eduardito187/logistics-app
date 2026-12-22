// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'upload_carrier_delivery_photo_data.dart';

part 'post_app_carriers_trips_trip_id_photos_response.g.dart';

@JsonSerializable()
class PostAppCarriersTripsTripIdPhotosResponse {
  const PostAppCarriersTripsTripIdPhotosResponse({this.data});

  factory PostAppCarriersTripsTripIdPhotosResponse.fromJson(
    Map<String, Object?> json,
  ) => _$PostAppCarriersTripsTripIdPhotosResponseFromJson(json);

  final UploadCarrierDeliveryPhotoData? data;

  Map<String, Object?> toJson() =>
      _$PostAppCarriersTripsTripIdPhotosResponseToJson(this);
}
