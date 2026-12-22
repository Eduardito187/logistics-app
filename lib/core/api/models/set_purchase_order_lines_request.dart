// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'lines2.dart';

part 'set_purchase_order_lines_request.g.dart';

@JsonSerializable()
class SetPurchaseOrderLinesRequest {
  const SetPurchaseOrderLinesRequest({required this.lines});

  factory SetPurchaseOrderLinesRequest.fromJson(Map<String, Object?> json) =>
      _$SetPurchaseOrderLinesRequestFromJson(json);

  final List<Lines2> lines;

  Map<String, Object?> toJson() => _$SetPurchaseOrderLinesRequestToJson(this);
}
