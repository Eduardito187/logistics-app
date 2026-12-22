// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'reconcile_cash_session_request.g.dart';

@JsonSerializable()
class ReconcileCashSessionRequest {
  const ReconcileCashSessionRequest({
    required this.declaredCents,
    required this.reconciledBy,
  });

  factory ReconcileCashSessionRequest.fromJson(Map<String, Object?> json) =>
      _$ReconcileCashSessionRequestFromJson(json);

  @JsonKey(name: 'declared_cents')
  final int declaredCents;
  @JsonKey(name: 'reconciled_by')
  final String reconciledBy;

  Map<String, Object?> toJson() => _$ReconcileCashSessionRequestToJson(this);
}
