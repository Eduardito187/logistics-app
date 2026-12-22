// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'bonded_entry.dart';
import 'list_meta.dart';

part 'get_integrations_customs_bonded_entries_response.g.dart';

@JsonSerializable()
class GetIntegrationsCustomsBondedEntriesResponse {
  const GetIntegrationsCustomsBondedEntriesResponse({
    required this.data,
    this.meta,
  });

  factory GetIntegrationsCustomsBondedEntriesResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetIntegrationsCustomsBondedEntriesResponseFromJson(json);

  final List<BondedEntry> data;
  final ListMeta? meta;

  Map<String, Object?> toJson() =>
      _$GetIntegrationsCustomsBondedEntriesResponseToJson(this);
}
