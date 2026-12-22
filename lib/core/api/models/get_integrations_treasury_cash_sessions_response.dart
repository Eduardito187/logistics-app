// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'cash_session.dart';
import 'list_meta.dart';

part 'get_integrations_treasury_cash_sessions_response.g.dart';

@JsonSerializable()
class GetIntegrationsTreasuryCashSessionsResponse {
  const GetIntegrationsTreasuryCashSessionsResponse({
    required this.data,
    this.meta,
  });

  factory GetIntegrationsTreasuryCashSessionsResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetIntegrationsTreasuryCashSessionsResponseFromJson(json);

  final List<CashSession> data;
  final ListMeta? meta;

  Map<String, Object?> toJson() =>
      _$GetIntegrationsTreasuryCashSessionsResponseToJson(this);
}
