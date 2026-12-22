// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'public_tracking.dart';

part 'get_channels_tracking_by_order_reference_response.g.dart';

@JsonSerializable()
class GetChannelsTrackingByOrderReferenceResponse {
  const GetChannelsTrackingByOrderReferenceResponse({required this.data});

  factory GetChannelsTrackingByOrderReferenceResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetChannelsTrackingByOrderReferenceResponseFromJson(json);

  final PublicTracking data;

  Map<String, Object?> toJson() =>
      _$GetChannelsTrackingByOrderReferenceResponseToJson(this);
}
