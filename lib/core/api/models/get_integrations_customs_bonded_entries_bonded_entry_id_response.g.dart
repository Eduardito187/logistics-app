// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_integrations_customs_bonded_entries_bonded_entry_id_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIntegrationsCustomsBondedEntriesBondedEntryIdResponse
_$GetIntegrationsCustomsBondedEntriesBondedEntryIdResponseFromJson(
  Map<String, dynamic> json,
) => GetIntegrationsCustomsBondedEntriesBondedEntryIdResponse(
  data: json['data'] == null
      ? null
      : BondedEntry.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic>
_$GetIntegrationsCustomsBondedEntriesBondedEntryIdResponseToJson(
  GetIntegrationsCustomsBondedEntriesBondedEntryIdResponse instance,
) => <String, dynamic>{'data': instance.data};
