// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/accepted_envelope.dart';
import '../models/create_purchase_order_request.dart';
import '../models/purchase_order_collection.dart';
import '../models/purchase_order_envelope.dart';
import '../models/receive_purchase_order_request.dart';
import '../models/register_supplier_request.dart';
import '../models/set_purchase_order_lines_request.dart';
import '../models/status.dart';
import '../models/status9.dart';
import '../models/supplier_collection.dart';
import '../models/supplier_envelope.dart';
import '../models/update_supplier_request.dart';

part 'procurement_client.g.dart';

@RestApi()
abstract class ProcurementClient {
  factory ProcurementClient(Dio dio, {String? baseUrl}) = _ProcurementClient;

  /// Register a supplier
  @POST('/integrations/procurement/suppliers')
  Future<AcceptedEnvelope> registerSupplier({
    @Body() required RegisterSupplierRequest body,
  });

  /// List suppliers
  @GET('/integrations/procurement/suppliers')
  Future<SupplierCollection> listSuppliers({@Query('status') Status? status});

  /// Get a supplier
  @GET('/integrations/procurement/suppliers/{supplierId}')
  Future<SupplierEnvelope> getSupplier({
    @Path('supplierId') required String supplierId,
  });

  /// Update a supplier
  @PUT('/integrations/procurement/suppliers/{supplierId}')
  Future<AcceptedEnvelope> updateSupplier({
    @Path('supplierId') required String supplierId,
    @Body() required UpdateSupplierRequest body,
  });

  /// Suspend a supplier
  @POST('/integrations/procurement/suppliers/{supplierId}/suspend')
  Future<AcceptedEnvelope> suspendSupplier({
    @Path('supplierId') required String supplierId,
  });

  /// Activate a supplier
  @POST('/integrations/procurement/suppliers/{supplierId}/activate')
  Future<AcceptedEnvelope> activateSupplier({
    @Path('supplierId') required String supplierId,
  });

  /// Create a purchase order
  @POST('/integrations/procurement/purchase-orders')
  Future<AcceptedEnvelope> createPurchaseOrder({
    @Body() required CreatePurchaseOrderRequest body,
  });

  /// List purchase orders
  @GET('/integrations/procurement/purchase-orders')
  Future<PurchaseOrderCollection> listPurchaseOrders({
    @Query('status') Status9? status,
    @Query('supplier_id') String? supplierId,
  });

  /// Get a purchase order
  @GET('/integrations/procurement/purchase-orders/{purchaseOrderId}')
  Future<PurchaseOrderEnvelope> getPurchaseOrder({
    @Path('purchaseOrderId') required String purchaseOrderId,
  });

  /// Replace purchase order lines (draft only)
  @PUT('/integrations/procurement/purchase-orders/{purchaseOrderId}/lines')
  Future<AcceptedEnvelope> setPurchaseOrderLines({
    @Path('purchaseOrderId') required String purchaseOrderId,
    @Body() required SetPurchaseOrderLinesRequest body,
  });

  /// Approve a purchase order
  @POST('/integrations/procurement/purchase-orders/{purchaseOrderId}/approve')
  Future<AcceptedEnvelope> approvePurchaseOrder({
    @Path('purchaseOrderId') required String purchaseOrderId,
  });

  /// Receive goods against a purchase order
  @POST('/integrations/procurement/purchase-orders/{purchaseOrderId}/receive')
  Future<AcceptedEnvelope> receivePurchaseOrder({
    @Path('purchaseOrderId') required String purchaseOrderId,
    @Body() required ReceivePurchaseOrderRequest body,
  });

  /// Close a purchase order
  @POST('/integrations/procurement/purchase-orders/{purchaseOrderId}/close')
  Future<AcceptedEnvelope> closePurchaseOrder({
    @Path('purchaseOrderId') required String purchaseOrderId,
  });

  /// Cancel a purchase order
  @POST('/integrations/procurement/purchase-orders/{purchaseOrderId}/cancel')
  Future<AcceptedEnvelope> cancelPurchaseOrder({
    @Path('purchaseOrderId') required String purchaseOrderId,
  });
}
