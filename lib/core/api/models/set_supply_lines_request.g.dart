// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_supply_lines_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetSupplyLinesRequest _$SetSupplyLinesRequestFromJson(
  Map<String, dynamic> json,
) => SetSupplyLinesRequest(
  lines: (json['lines'] as List<dynamic>)
      .map((e) => SupplyLine.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SetSupplyLinesRequestToJson(
  SetSupplyLinesRequest instance,
) => <String, dynamic>{'lines': instance.lines};
