// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'service_order.dart';

part 'get_app_service_orders_service_order_id_response.g.dart';

@JsonSerializable()
class GetAppServiceOrdersServiceOrderIdResponse {
  const GetAppServiceOrdersServiceOrderIdResponse({this.data});

  factory GetAppServiceOrdersServiceOrderIdResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetAppServiceOrdersServiceOrderIdResponseFromJson(json);

  final ServiceOrder? data;

  Map<String, Object?> toJson() =>
      _$GetAppServiceOrdersServiceOrderIdResponseToJson(this);
}
