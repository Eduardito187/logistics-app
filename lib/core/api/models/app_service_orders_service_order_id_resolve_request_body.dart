// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'checklist.dart';

part 'app_service_orders_service_order_id_resolve_request_body.g.dart';

@JsonSerializable()
class AppServiceOrdersServiceOrderIdResolveRequestBody {
  const AppServiceOrdersServiceOrderIdResolveRequestBody({
    required this.photoUrls,
    this.checklist,
  });

  factory AppServiceOrdersServiceOrderIdResolveRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$AppServiceOrdersServiceOrderIdResolveRequestBodyFromJson(json);

  @JsonKey(name: 'photo_urls')
  final List<String> photoUrls;
  final List<Checklist>? checklist;

  Map<String, Object?> toJson() =>
      _$AppServiceOrdersServiceOrderIdResolveRequestBodyToJson(this);
}
