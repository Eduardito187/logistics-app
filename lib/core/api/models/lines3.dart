// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'lines3.g.dart';

@JsonSerializable()
class Lines3 {
  const Lines3({required this.sku, required this.accepted, this.expiresAt});

  factory Lines3.fromJson(Map<String, Object?> json) => _$Lines3FromJson(json);

  final String sku;
  final int accepted;
  @JsonKey(name: 'expires_at')
  final DateTime? expiresAt;

  Map<String, Object?> toJson() => _$Lines3ToJson(this);
}
