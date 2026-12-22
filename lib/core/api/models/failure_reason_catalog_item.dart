// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'failure_resolution.dart';

part 'failure_reason_catalog_item.g.dart';

@JsonSerializable()
class FailureReasonCatalogItem {
  const FailureReasonCatalogItem({
    required this.code,
    required this.label,
    required this.active,
    required this.requiresPhoto,
    required this.requiresNote,
    required this.sortOrder,
    this.noteLabel,
    this.allowedResolutions,
    this.defaultResolution,
  });

  factory FailureReasonCatalogItem.fromJson(Map<String, Object?> json) =>
      _$FailureReasonCatalogItemFromJson(json);

  /// Identidad estable (slug en mayúsculas). No es UUID.
  final String code;
  final String label;
  final bool active;
  @JsonKey(name: 'requires_photo')
  final bool requiresPhoto;
  @JsonKey(name: 'requires_note')
  final bool requiresNote;
  @JsonKey(name: 'note_label')
  final String? noteLabel;
  @JsonKey(name: 'sort_order')
  final int sortOrder;

  /// Resoluciones permitidas para este motivo. Lista vacía = todas las resoluciones habilitadas.
  @JsonKey(name: 'allowed_resolutions')
  final List<FailureResolution>? allowedResolutions;

  /// Resolución preseleccionada en la app al elegir este motivo.
  @JsonKey(name: 'default_resolution')
  final FailureResolution? defaultResolution;

  Map<String, Object?> toJson() => _$FailureReasonCatalogItemToJson(this);
}
