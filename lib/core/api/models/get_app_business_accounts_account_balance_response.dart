// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'get_business_account_balance_data.dart';

part 'get_app_business_accounts_account_balance_response.g.dart';

@JsonSerializable()
class GetAppBusinessAccountsAccountBalanceResponse {
  const GetAppBusinessAccountsAccountBalanceResponse({this.data});

  factory GetAppBusinessAccountsAccountBalanceResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GetAppBusinessAccountsAccountBalanceResponseFromJson(json);

  final GetBusinessAccountBalanceData? data;

  Map<String, Object?> toJson() =>
      _$GetAppBusinessAccountsAccountBalanceResponseToJson(this);
}
