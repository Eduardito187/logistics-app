// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CashSession _$CashSessionFromJson(Map<String, dynamic> json) => CashSession(
  id: json['id'] as String,
  actorId: json['actor_id'] as String,
  sessionDate: DateTime.parse(json['session_date'] as String),
  currency: json['currency'] as String,
  collectedCents: (json['collected_cents'] as num).toInt(),
  status: CashSessionStatus.fromJson(json['status'] as String),
  entries: (json['entries'] as List<dynamic>)
      .map((e) => CashCollectionEntry.fromJson(e as Map<String, dynamic>))
      .toList(),
  declaredCents: (json['declared_cents'] as num?)?.toInt(),
  varianceCents: (json['variance_cents'] as num?)?.toInt(),
  reconciledBy: json['reconciled_by'] as String?,
  reconciledAt: json['reconciled_at'] == null
      ? null
      : DateTime.parse(json['reconciled_at'] as String),
);

Map<String, dynamic> _$CashSessionToJson(CashSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'actor_id': instance.actorId,
      'session_date': instance.sessionDate.toIso8601String(),
      'currency': instance.currency,
      'collected_cents': instance.collectedCents,
      'status': instance.status,
      'declared_cents': instance.declaredCents,
      'variance_cents': instance.varianceCents,
      'reconciled_by': instance.reconciledBy,
      'reconciled_at': instance.reconciledAt?.toIso8601String(),
      'entries': instance.entries,
    };
