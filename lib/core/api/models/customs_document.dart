// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'customs_document_type.dart';

part 'customs_document.g.dart';

@JsonSerializable()
class CustomsDocument {
  const CustomsDocument({
    required this.type,
    required this.reference,
    this.issuedAt,
  });

  factory CustomsDocument.fromJson(Map<String, Object?> json) =>
      _$CustomsDocumentFromJson(json);

  final CustomsDocumentType type;
  final String reference;
  @JsonKey(name: 'issued_at')
  final DateTime? issuedAt;

  Map<String, Object?> toJson() => _$CustomsDocumentToJson(this);
}
