// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_integrations_treasury_cash_sessions_cash_session_id_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIntegrationsTreasuryCashSessionsCashSessionIdResponse
_$GetIntegrationsTreasuryCashSessionsCashSessionIdResponseFromJson(
  Map<String, dynamic> json,
) => GetIntegrationsTreasuryCashSessionsCashSessionIdResponse(
  data: json['data'] == null
      ? null
      : CashSession.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic>
_$GetIntegrationsTreasuryCashSessionsCashSessionIdResponseToJson(
  GetIntegrationsTreasuryCashSessionsCashSessionIdResponse instance,
) => <String, dynamic>{'data': instance.data};
