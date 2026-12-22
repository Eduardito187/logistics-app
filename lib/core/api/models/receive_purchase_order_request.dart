// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'lines3.dart';

part 'receive_purchase_order_request.g.dart';

@JsonSerializable()
class ReceivePurchaseOrderRequest {
  const ReceivePurchaseOrderRequest({
    required this.warehouseId,
    required this.lines,
  });

  factory ReceivePurchaseOrderRequest.fromJson(Map<String, Object?> json) =>
      _$ReceivePurchaseOrderRequestFromJson(json);

  @JsonKey(name: 'warehouse_id')
  final String warehouseId;
  final List<Lines3> lines;

  Map<String, Object?> toJson() => _$ReceivePurchaseOrderRequestToJson(this);
}
