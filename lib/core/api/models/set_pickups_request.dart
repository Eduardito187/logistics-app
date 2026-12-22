// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'pickup_point.dart';

part 'set_pickups_request.g.dart';

@JsonSerializable()
class SetPickupsRequest {
  const SetPickupsRequest({required this.pickups});

  factory SetPickupsRequest.fromJson(Map<String, Object?> json) =>
      _$SetPickupsRequestFromJson(json);

  final List<PickupPoint> pickups;

  Map<String, Object?> toJson() => _$SetPickupsRequestToJson(this);
}
