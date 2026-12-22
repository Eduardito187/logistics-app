// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServiceOrder _$ServiceOrderFromJson(Map<String, dynamic> json) => ServiceOrder(
  id: json['id'] as String?,
  code: json['code'] as String?,
  type: json['type'] == null
      ? null
      : ServiceOrderType.fromJson(json['type'] as String),
  customerName: json['customer_name'] as String?,
  customerId: json['customer_id'] as String?,
  address: json['address'] as String?,
  originKind: json['origin_kind'] == null
      ? null
      : ServiceOrderOriginKind.fromJson(json['origin_kind'] as String),
  originReference: json['origin_reference'] as String?,
  technicianId: json['technician_id'] as String?,
  scheduledDate: json['scheduled_date'] == null
      ? null
      : DateTime.parse(json['scheduled_date'] as String),
  window: json['window'] as String?,
  status: json['status'] == null
      ? null
      : ServiceOrderStatus.fromJson(json['status'] as String),
  photoUrls: (json['photo_urls'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  checklist: (json['checklist'] as List<dynamic>?)
      ?.map((e) => Checklist2.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ServiceOrderToJson(ServiceOrder instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'type': instance.type,
      'customer_name': instance.customerName,
      'customer_id': instance.customerId,
      'address': instance.address,
      'origin_kind': instance.originKind,
      'origin_reference': instance.originReference,
      'technician_id': instance.technicianId,
      'scheduled_date': instance.scheduledDate?.toIso8601String(),
      'window': instance.window,
      'status': instance.status,
      'photo_urls': instance.photoUrls,
      'checklist': instance.checklist,
    };
