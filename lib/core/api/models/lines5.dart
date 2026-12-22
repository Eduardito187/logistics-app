// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'lines5.g.dart';

@JsonSerializable()
class Lines5 {
  const Lines5({
    required this.sku,
    required this.productName,
    required this.total,
    required this.delivered,
    required this.pending,
  });

  factory Lines5.fromJson(Map<String, Object?> json) => _$Lines5FromJson(json);

  final String sku;
  @JsonKey(name: 'product_name')
  final String productName;
  final int total;
  final int delivered;
  final int pending;

  Map<String, Object?> toJson() => _$Lines5ToJson(this);
}
