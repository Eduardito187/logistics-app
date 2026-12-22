// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_tracking_eta_window.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicTrackingEtaWindow _$PublicTrackingEtaWindowFromJson(
  Map<String, dynamic> json,
) => PublicTrackingEtaWindow(
  from: DateTime.parse(json['from'] as String),
  to: DateTime.parse(json['to'] as String),
);

Map<String, dynamic> _$PublicTrackingEtaWindowToJson(
  PublicTrackingEtaWindow instance,
) => <String, dynamic>{
  'from': instance.from.toIso8601String(),
  'to': instance.to.toIso8601String(),
};
