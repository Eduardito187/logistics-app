// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'contact.g.dart';

@JsonSerializable()
class Contact {
  const Contact({this.contactName, this.email, this.phone});

  factory Contact.fromJson(Map<String, Object?> json) =>
      _$ContactFromJson(json);

  @JsonKey(name: 'contact_name')
  final String? contactName;
  final String? email;
  final String? phone;

  Map<String, Object?> toJson() => _$ContactToJson(this);
}
