// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'checklist2.dart';
import 'service_order_origin_kind.dart';
import 'service_order_status.dart';
import 'service_order_type.dart';

part 'service_order.g.dart';

/// Orden de servicio tecnico (OLA 5.1).
@JsonSerializable()
class ServiceOrder {
  const ServiceOrder({
    this.id,
    this.code,
    this.type,
    this.customerName,
    this.customerId,
    this.address,
    this.originKind,
    this.originReference,
    this.technicianId,
    this.scheduledDate,
    this.window,
    this.status,
    this.photoUrls,
    this.checklist,
  });

  factory ServiceOrder.fromJson(Map<String, Object?> json) =>
      _$ServiceOrderFromJson(json);

  final String? id;
  final String? code;
  final ServiceOrderType? type;
  @JsonKey(name: 'customer_name')
  final String? customerName;
  @JsonKey(name: 'customer_id')
  final String? customerId;
  final String? address;
  @JsonKey(name: 'origin_kind')
  final ServiceOrderOriginKind? originKind;
  @JsonKey(name: 'origin_reference')
  final String? originReference;
  @JsonKey(name: 'technician_id')
  final String? technicianId;
  @JsonKey(name: 'scheduled_date')
  final DateTime? scheduledDate;
  final String? window;
  final ServiceOrderStatus? status;
  @JsonKey(name: 'photo_urls')
  final List<String>? photoUrls;
  final List<Checklist2>? checklist;

  Map<String, Object?> toJson() => _$ServiceOrderToJson(this);
}
