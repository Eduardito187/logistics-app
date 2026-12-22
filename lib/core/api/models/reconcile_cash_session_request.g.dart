// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reconcile_cash_session_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReconcileCashSessionRequest _$ReconcileCashSessionRequestFromJson(
  Map<String, dynamic> json,
) => ReconcileCashSessionRequest(
  declaredCents: (json['declared_cents'] as num).toInt(),
  reconciledBy: json['reconciled_by'] as String,
);

Map<String, dynamic> _$ReconcileCashSessionRequestToJson(
  ReconcileCashSessionRequest instance,
) => <String, dynamic>{
  'declared_cents': instance.declaredCents,
  'reconciled_by': instance.reconciledBy,
};
