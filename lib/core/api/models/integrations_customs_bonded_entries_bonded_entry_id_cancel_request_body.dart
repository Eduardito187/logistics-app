// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'integrations_customs_bonded_entries_bonded_entry_id_cancel_request_body.g.dart';

@JsonSerializable()
class IntegrationsCustomsBondedEntriesBondedEntryIdCancelRequestBody {
  const IntegrationsCustomsBondedEntriesBondedEntryIdCancelRequestBody({
    required this.reason,
  });

  factory IntegrationsCustomsBondedEntriesBondedEntryIdCancelRequestBody.fromJson(
    Map<String, Object?> json,
  ) => _$IntegrationsCustomsBondedEntriesBondedEntryIdCancelRequestBodyFromJson(
    json,
  );

  final String reason;

  Map<String, Object?> toJson() =>
      _$IntegrationsCustomsBondedEntriesBondedEntryIdCancelRequestBodyToJson(
        this,
      );
}
