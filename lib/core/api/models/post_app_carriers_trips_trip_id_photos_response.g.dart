// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_app_carriers_trips_trip_id_photos_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostAppCarriersTripsTripIdPhotosResponse
_$PostAppCarriersTripsTripIdPhotosResponseFromJson(Map<String, dynamic> json) =>
    PostAppCarriersTripsTripIdPhotosResponse(
      data: json['data'] == null
          ? null
          : UploadCarrierDeliveryPhotoData.fromJson(
              json['data'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$PostAppCarriersTripsTripIdPhotosResponseToJson(
  PostAppCarriersTripsTripIdPhotosResponse instance,
) => <String, dynamic>{'data': instance.data};
