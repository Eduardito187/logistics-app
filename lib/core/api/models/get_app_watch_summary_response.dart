// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'watch_summary.dart';

part 'get_app_watch_summary_response.g.dart';

@JsonSerializable()
class GetAppWatchSummaryResponse {
  const GetAppWatchSummaryResponse({required this.data});

  factory GetAppWatchSummaryResponse.fromJson(Map<String, Object?> json) =>
      _$GetAppWatchSummaryResponseFromJson(json);

  final WatchSummary data;

  Map<String, Object?> toJson() => _$GetAppWatchSummaryResponseToJson(this);
}
