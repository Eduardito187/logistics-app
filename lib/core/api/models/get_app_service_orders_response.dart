// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'service_order.dart';
import 'list_meta.dart';

part 'get_app_service_orders_response.g.dart';

@JsonSerializable()
class GetAppServiceOrdersResponse {
  const GetAppServiceOrdersResponse({this.data, this.meta});

  factory GetAppServiceOrdersResponse.fromJson(Map<String, Object?> json) =>
      _$GetAppServiceOrdersResponseFromJson(json);

  final List<ServiceOrder>? data;
  final ListMeta? meta;

  Map<String, Object?> toJson() => _$GetAppServiceOrdersResponseToJson(this);
}
