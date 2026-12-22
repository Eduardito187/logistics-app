// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'get_warehouse_layout_data.g.dart';

@JsonSerializable()
class GetWarehouseLayoutData {
  const GetWarehouseLayoutData({this.nodeId, this.envelope, this.bins});

  factory GetWarehouseLayoutData.fromJson(Map<String, Object?> json) =>
      _$GetWarehouseLayoutDataFromJson(json);

  @JsonKey(name: 'node_id')
  final String? nodeId;
  final dynamic envelope;
  final List<dynamic>? bins;

  Map<String, Object?> toJson() => _$GetWarehouseLayoutDataToJson(this);
}
