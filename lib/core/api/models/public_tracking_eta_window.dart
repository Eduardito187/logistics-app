// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'public_tracking_eta_window.g.dart';

/// Estimated arrival window (ISO 8601), +/- uncertainty around the estimated time.
@JsonSerializable()
class PublicTrackingEtaWindow {
  const PublicTrackingEtaWindow({required this.from, required this.to});

  factory PublicTrackingEtaWindow.fromJson(Map<String, Object?> json) =>
      _$PublicTrackingEtaWindowFromJson(json);

  final DateTime from;
  final DateTime to;

  Map<String, Object?> toJson() => _$PublicTrackingEtaWindowToJson(this);
}
