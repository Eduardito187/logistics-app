// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customs_document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomsDocument _$CustomsDocumentFromJson(Map<String, dynamic> json) =>
    CustomsDocument(
      type: CustomsDocumentType.fromJson(json['type'] as String),
      reference: json['reference'] as String,
      issuedAt: json['issued_at'] == null
          ? null
          : DateTime.parse(json['issued_at'] as String),
    );

Map<String, dynamic> _$CustomsDocumentToJson(CustomsDocument instance) =>
    <String, dynamic>{
      'type': instance.type,
      'reference': instance.reference,
      'issued_at': instance.issuedAt?.toIso8601String(),
    };
