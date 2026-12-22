import 'package:flutter/foundation.dart';

/// Un punto del checklist de una orden de servicio: qué revisar, si pasó y una
/// nota opcional. El backend manda el checklist "plantilla" (con `passed` en el
/// estado actual) y la app lo devuelve completo al resolver.
@immutable
class ServiceChecklistItem {
  const ServiceChecklistItem({
    required this.label,
    required this.passed,
    this.note,
  });

  factory ServiceChecklistItem.fromJson(Map<String, Object?> json) =>
      ServiceChecklistItem(
        label: (json['label'] as String?)?.trim() ?? '',
        passed: json['passed'] == true,
        note: _note(json['note']),
      );

  final String label;
  final bool passed;
  final String? note;

  Map<String, Object?> toJson() => {
    'label': label,
    'passed': passed,
    if (note != null && note!.isNotEmpty) 'note': note,
  };

  static const Object _unset = Object();

  ServiceChecklistItem copyWith({bool? passed, Object? note = _unset}) =>
      ServiceChecklistItem(
        label: label,
        passed: passed ?? this.passed,
        note: identical(note, _unset) ? this.note : note as String?,
      );

  static String? _note(Object? value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
