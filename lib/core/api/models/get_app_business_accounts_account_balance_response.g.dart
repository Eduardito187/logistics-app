// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_app_business_accounts_account_balance_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAppBusinessAccountsAccountBalanceResponse
_$GetAppBusinessAccountsAccountBalanceResponseFromJson(
  Map<String, dynamic> json,
) => GetAppBusinessAccountsAccountBalanceResponse(
  data: json['data'] == null
      ? null
      : GetBusinessAccountBalanceData.fromJson(
          json['data'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$GetAppBusinessAccountsAccountBalanceResponseToJson(
  GetAppBusinessAccountsAccountBalanceResponse instance,
) => <String, dynamic>{'data': instance.data};
