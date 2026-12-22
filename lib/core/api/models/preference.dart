// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'preference.g.dart';

@JsonSerializable()
class Preference {
  const Preference({this.kind, this.from, this.to});

  factory Preference.fromJson(Map<String, Object?> json) =>
      _$PreferenceFromJson(json);

  final String? kind;

  /// H:i time boundary.
  final String? from;

  /// H:i time boundary.
  final String? to;

  Map<String, Object?> toJson() => _$PreferenceToJson(this);
}
