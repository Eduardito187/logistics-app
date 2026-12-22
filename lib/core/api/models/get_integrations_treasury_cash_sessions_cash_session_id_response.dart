// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'cash_session.dart';

part 'get_integrations_treasury_cash_sessions_cash_session_id_response.g.dart';

@JsonSerializable()
class GetIntegrationsTreasuryCashSessionsCashSessionIdResponse {
  const GetIntegrationsTreasuryCashSessionsCashSessionIdResponse({this.data});

  factory GetIntegrationsTreasuryCashSessionsCashSessionIdResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetIntegrationsTreasuryCashSessionsCashSessionIdResponseFromJson(json);

  final CashSession? data;

  Map<String, Object?> toJson() =>
      _$GetIntegrationsTreasuryCashSessionsCashSessionIdResponseToJson(this);
}
