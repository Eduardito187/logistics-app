// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_integrations_treasury_cash_sessions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIntegrationsTreasuryCashSessionsResponse
_$GetIntegrationsTreasuryCashSessionsResponseFromJson(
  Map<String, dynamic> json,
) => GetIntegrationsTreasuryCashSessionsResponse(
  data: (json['data'] as List<dynamic>)
      .map((e) => CashSession.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: json['meta'] == null
      ? null
      : ListMeta.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetIntegrationsTreasuryCashSessionsResponseToJson(
  GetIntegrationsTreasuryCashSessionsResponse instance,
) => <String, dynamic>{'data': instance.data, 'meta': instance.meta};
