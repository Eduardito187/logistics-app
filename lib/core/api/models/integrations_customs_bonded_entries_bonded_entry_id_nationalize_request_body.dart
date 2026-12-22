// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'integrations_customs_bonded_entries_bonded_entry_id_nationalize_request_body.g.dart';

@JsonSerializable()
class IntegrationsCustomsBondedEntriesBondedEntryIdNationalizeRequestBody {
  const IntegrationsCustomsBondedEntriesBondedEntryIdNationalizeRequestBody({
    this.warehouseId,
  });

  factory IntegrationsCustomsBondedEntriesBondedEntryIdNationalizeRequestBody.fromJson(
    Map<String, Object?> json,
  ) =>
      _$IntegrationsCustomsBondedEntriesBondedEntryIdNationalizeRequestBodyFromJson(
        json,
      );

  /// Optional destination override
  @JsonKey(name: 'warehouse_id')
  final String? warehouseId;

  Map<String, Object?> toJson() =>
      _$IntegrationsCustomsBondedEntriesBondedEntryIdNationalizeRequestBodyToJson(
        this,
      );
}
