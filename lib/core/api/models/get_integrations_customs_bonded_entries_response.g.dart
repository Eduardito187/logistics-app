// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_integrations_customs_bonded_entries_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIntegrationsCustomsBondedEntriesResponse
_$GetIntegrationsCustomsBondedEntriesResponseFromJson(
  Map<String, dynamic> json,
) => GetIntegrationsCustomsBondedEntriesResponse(
  data: (json['data'] as List<dynamic>)
      .map((e) => BondedEntry.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: json['meta'] == null
      ? null
      : ListMeta.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetIntegrationsCustomsBondedEntriesResponseToJson(
  GetIntegrationsCustomsBondedEntriesResponse instance,
) => <String, dynamic>{'data': instance.data, 'meta': instance.meta};
