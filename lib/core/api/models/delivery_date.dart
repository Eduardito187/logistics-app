// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'delivery_date.g.dart';

@JsonSerializable()
class DeliveryDate {
  const DeliveryDate({this.municipalityId, this.date, this.windowCount});

  factory DeliveryDate.fromJson(Map<String, Object?> json) =>
      _$DeliveryDateFromJson(json);

  @JsonKey(name: 'municipality_id')
  final String? municipalityId;
  final DateTime? date;
  @JsonKey(name: 'window_count')
  final int? windowCount;

  Map<String, Object?> toJson() => _$DeliveryDateToJson(this);
}
