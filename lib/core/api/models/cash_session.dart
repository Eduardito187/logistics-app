// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'cash_collection_entry.dart';
import 'cash_session_status.dart';

part 'cash_session.g.dart';

@JsonSerializable()
class CashSession {
  const CashSession({
    required this.id,
    required this.actorId,
    required this.sessionDate,
    required this.currency,
    required this.collectedCents,
    required this.status,
    required this.entries,
    this.declaredCents,
    this.varianceCents,
    this.reconciledBy,
    this.reconciledAt,
  });

  factory CashSession.fromJson(Map<String, Object?> json) =>
      _$CashSessionFromJson(json);

  final String id;

  /// User id that collected the cash (collected_by_user_id).
  @JsonKey(name: 'actor_id')
  final String actorId;
  @JsonKey(name: 'session_date')
  final DateTime sessionDate;
  final String currency;

  /// Accumulated collected total (expected), in cents.
  @JsonKey(name: 'collected_cents')
  final int collectedCents;
  final CashSessionStatus status;
  @JsonKey(name: 'declared_cents')
  final int? declaredCents;

  /// declared_cents - collected_cents.
  @JsonKey(name: 'variance_cents')
  final int? varianceCents;
  @JsonKey(name: 'reconciled_by')
  final String? reconciledBy;
  @JsonKey(name: 'reconciled_at')
  final DateTime? reconciledAt;
  final List<CashCollectionEntry> entries;

  Map<String, Object?> toJson() => _$CashSessionToJson(this);
}
