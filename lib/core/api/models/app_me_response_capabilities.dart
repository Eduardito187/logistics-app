// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

@JsonEnum()
enum AppMeResponseCapabilities {
  /// Incorrect name has been replaced. Original name: `route.view`.
  @JsonValue('route.view')
  undefined0('route.view'),

  /// Incorrect name has been replaced. Original name: `delivery.pod`.
  @JsonValue('delivery.pod')
  undefined1('delivery.pod'),

  /// Incorrect name has been replaced. Original name: `delivery.handoff`.
  @JsonValue('delivery.handoff')
  undefined2('delivery.handoff'),

  /// Incorrect name has been replaced. Original name: `delivery.fail`.
  @JsonValue('delivery.fail')
  undefined3('delivery.fail'),

  /// Incorrect name has been replaced. Original name: `odometer.record`.
  @JsonValue('odometer.record')
  undefined4('odometer.record'),

  /// Incorrect name has been replaced. Original name: `delivery.skip`.
  @JsonValue('delivery.skip')
  undefined5('delivery.skip'),

  /// Incorrect name has been replaced. Original name: `issue.report`.
  @JsonValue('issue.report')
  undefined6('issue.report'),

  /// Incorrect name has been replaced. Original name: `vehicle.incident`.
  @JsonValue('vehicle.incident')
  undefined7('vehicle.incident'),

  /// Incorrect name has been replaced. Original name: `service.view`.
  @JsonValue('service.view')
  undefined8('service.view'),

  /// Incorrect name has been replaced. Original name: `worklist.view`.
  @JsonValue('worklist.view')
  undefined9('worklist.view'),

  /// Incorrect name has been replaced. Original name: `picking.scan`.
  @JsonValue('picking.scan')
  undefined10('picking.scan'),

  /// Incorrect name has been replaced. Original name: `labels.print`.
  @JsonValue('labels.print')
  undefined11('labels.print'),

  /// Incorrect name has been replaced. Original name: `loading.scan`.
  @JsonValue('loading.scan')
  undefined12('loading.scan'),

  /// Incorrect name has been replaced. Original name: `node.receive`.
  @JsonValue('node.receive')
  undefined13('node.receive'),

  /// Incorrect name has been replaced. Original name: `pickup.counter`.
  @JsonValue('pickup.counter')
  undefined14('pickup.counter'),

  /// Incorrect name has been replaced. Original name: `transfer.receive`.
  @JsonValue('transfer.receive')
  undefined15('transfer.receive'),

  /// Incorrect name has been replaced. Original name: `returns.manage`.
  @JsonValue('returns.manage')
  undefined16('returns.manage'),

  /// Incorrect name has been replaced. Original name: `assignments.view`.
  @JsonValue('assignments.view')
  undefined17('assignments.view'),

  /// Incorrect name has been replaced. Original name: `trip.start`.
  @JsonValue('trip.start')
  undefined18('trip.start'),

  /// Incorrect name has been replaced. Original name: `trip.close`.
  @JsonValue('trip.close')
  undefined19('trip.close'),

  /// Incorrect name has been replaced. Original name: `rates.view`.
  @JsonValue('rates.view')
  undefined20('rates.view'),

  /// Incorrect name has been replaced. Original name: `delivery.close_short`.
  @JsonValue('delivery.close_short')
  undefined21('delivery.close_short'),

  /// Incorrect name has been replaced. Original name: `delivery.fail_resolve`.
  @JsonValue('delivery.fail_resolve')
  undefined22('delivery.fail_resolve'),

  /// Incorrect name has been replaced. Original name: `delivery.reschedule`.
  @JsonValue('delivery.reschedule')
  undefined23('delivery.reschedule'),

  /// Incorrect name has been replaced. Original name: `settlements.manage`.
  @JsonValue('settlements.manage')
  undefined24('settlements.manage'),

  /// Incorrect name has been replaced. Original name: `plan.view`.
  @JsonValue('plan.view')
  undefined25('plan.view'),

  /// Incorrect name has been replaced. Original name: `plan.publish`.
  @JsonValue('plan.publish')
  undefined26('plan.publish'),

  /// Incorrect name has been replaced. Original name: `trip.assistant`.
  @JsonValue('trip.assistant')
  undefined27('trip.assistant'),

  /// Incorrect name has been replaced. Original name: `crew.view`.
  @JsonValue('crew.view')
  undefined28('crew.view'),

  /// Incorrect name has been replaced. Original name: `vehicle.view`.
  @JsonValue('vehicle.view')
  undefined29('vehicle.view'),

  /// Incorrect name has been replaced. Original name: `staff.manage`.
  @JsonValue('staff.manage')
  undefined30('staff.manage'),

  /// Incorrect name has been replaced. Original name: `crews.manage`.
  @JsonValue('crews.manage')
  undefined31('crews.manage'),

  /// Incorrect name has been replaced. Original name: `calendar.manage`.
  @JsonValue('calendar.manage')
  undefined32('calendar.manage'),

  /// Incorrect name has been replaced. Original name: `reschedule.bulk`.
  @JsonValue('reschedule.bulk')
  undefined33('reschedule.bulk'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const AppMeResponseCapabilities(this.json);

  factory AppMeResponseCapabilities.fromJson(String json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;
  String toJson() {
    final value = json;
    if (value == null) {
      throw StateError(
        'Cannot convert enum value with null JSON representation to String. '
        'This usually happens for \$unknown or @JsonValue(null) entries.',
      );
    }
    return value as String;
  }

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<AppMeResponseCapabilities> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
