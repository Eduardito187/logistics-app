// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'bonded_entry.dart';

part 'get_integrations_customs_bonded_entries_bonded_entry_id_response.g.dart';

@JsonSerializable()
class GetIntegrationsCustomsBondedEntriesBondedEntryIdResponse {
  const GetIntegrationsCustomsBondedEntriesBondedEntryIdResponse({this.data});

  factory GetIntegrationsCustomsBondedEntriesBondedEntryIdResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetIntegrationsCustomsBondedEntriesBondedEntryIdResponseFromJson(json);

  final BondedEntry? data;

  Map<String, Object?> toJson() =>
      _$GetIntegrationsCustomsBondedEntriesBondedEntryIdResponseToJson(this);
}
