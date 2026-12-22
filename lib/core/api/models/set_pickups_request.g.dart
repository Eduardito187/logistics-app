// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_pickups_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetPickupsRequest _$SetPickupsRequestFromJson(Map<String, dynamic> json) =>
    SetPickupsRequest(
      pickups: (json['pickups'] as List<dynamic>)
          .map((e) => PickupPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SetPickupsRequestToJson(SetPickupsRequest instance) =>
    <String, dynamic>{'pickups': instance.pickups};
