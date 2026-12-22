// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';

import 'clients/system_client.dart';
import 'clients/capacity_client.dart';
import 'clients/carriers_client.dart';
import 'clients/picking_client.dart';
import 'clients/shipments_client.dart';
import 'clients/service_client.dart';
import 'clients/coverage_client.dart';
import 'clients/execution_client.dart';
import 'clients/fleet_client.dart';
import 'clients/fleet_ops_client.dart';
import 'clients/labels_client.dart';
import 'clients/network_client.dart';
import 'clients/notifications_client.dart';
import 'clients/outbox_client.dart';
import 'clients/planning_client.dart';
import 'clients/sap_connector_client.dart';
import 'clients/settings_client.dart';
import 'clients/tracking_client.dart';
import 'clients/promise_client.dart';
import 'clients/catalog_client.dart';
import 'clients/access_client.dart';
import 'clients/telemetry_client.dart';
import 'clients/auth_client.dart';
import 'clients/sellers_client.dart';
import 'clients/payments_client.dart';
import 'clients/inbound_client.dart';
import 'clients/inventory_client.dart';
import 'clients/procurement_client.dart';
import 'clients/customs_client.dart';
import 'clients/treasury_client.dart';
import 'clients/replenishment_client.dart';
import 'clients/app_staff_messaging_client.dart';
import 'clients/warehouse_client.dart';
import 'clients/settlement_client.dart';
import 'clients/returns_client.dart';
import 'clients/seller_portal_client.dart';
import 'clients/cart_client.dart';
import 'clients/orders_client.dart';
import 'clients/pricing_client.dart';
import 'clients/accounts_client.dart';
import 'clients/promotions_client.dart';
import 'clients/invoicing_client.dart';
import 'clients/search_client.dart';
import 'clients/staff_client.dart';
import 'clients/compensation_client.dart';

/// Dismac Logistics API `v1.0.0`.
///
/// Contrato de la plataforma logística Dismac. Es la FUENTE DE VERDAD entre este backend y la.
/// app interna (logistics-app), que genera su cliente Dart a partir de este archivo.
///
/// Tres puertas:.
///   - /api/v1/app/*          → app interna Flutter (tokens por usuario + dispositivo).
///   - /api/v1/channels/*     → app de clientes, web, call center (credenciales por canal).
///   - /api/v1/integrations/* → SAP, transportistas, webhooks (credenciales de servicio).
///
/// Regla: todo endpoint nuevo se agrega acá en el mismo cambio que lo implementa.
/// Un cambio incompatible exige /v2: siempre habrá choferes con una versión vieja de la app.
///
class LogisticsApi {
  LogisticsApi(Dio dio, {String? baseUrl}) : _dio = dio, _baseUrl = baseUrl;

  final Dio _dio;
  final String? _baseUrl;

  static String get version => '1.0.0';

  SystemClient? _system;
  CapacityClient? _capacity;
  CarriersClient? _carriers;
  PickingClient? _picking;
  ShipmentsClient? _shipments;
  ServiceClient? _service;
  CoverageClient? _coverage;
  ExecutionClient? _execution;
  FleetClient? _fleet;
  FleetOpsClient? _fleetOps;
  LabelsClient? _labels;
  NetworkClient? _network;
  NotificationsClient? _notifications;
  OutboxClient? _outbox;
  PlanningClient? _planning;
  SapConnectorClient? _sapConnector;
  SettingsClient? _settings;
  TrackingClient? _tracking;
  PromiseClient? _promise;
  CatalogClient? _catalog;
  AccessClient? _access;
  TelemetryClient? _telemetry;
  AuthClient? _auth;
  SellersClient? _sellers;
  PaymentsClient? _payments;
  InboundClient? _inbound;
  InventoryClient? _inventory;
  ProcurementClient? _procurement;
  CustomsClient? _customs;
  TreasuryClient? _treasury;
  ReplenishmentClient? _replenishment;
  AppStaffMessagingClient? _appStaffMessaging;
  WarehouseClient? _warehouse;
  SettlementClient? _settlement;
  ReturnsClient? _returns;
  SellerPortalClient? _sellerPortal;
  CartClient? _cart;
  OrdersClient? _orders;
  PricingClient? _pricing;
  AccountsClient? _accounts;
  PromotionsClient? _promotions;
  InvoicingClient? _invoicing;
  SearchClient? _search;
  StaffClient? _staff;
  CompensationClient? _compensation;

  SystemClient get system => _system ??= SystemClient(_dio, baseUrl: _baseUrl);

  CapacityClient get capacity =>
      _capacity ??= CapacityClient(_dio, baseUrl: _baseUrl);

  CarriersClient get carriers =>
      _carriers ??= CarriersClient(_dio, baseUrl: _baseUrl);

  PickingClient get picking =>
      _picking ??= PickingClient(_dio, baseUrl: _baseUrl);

  ShipmentsClient get shipments =>
      _shipments ??= ShipmentsClient(_dio, baseUrl: _baseUrl);

  ServiceClient get service =>
      _service ??= ServiceClient(_dio, baseUrl: _baseUrl);

  CoverageClient get coverage =>
      _coverage ??= CoverageClient(_dio, baseUrl: _baseUrl);

  ExecutionClient get execution =>
      _execution ??= ExecutionClient(_dio, baseUrl: _baseUrl);

  FleetClient get fleet => _fleet ??= FleetClient(_dio, baseUrl: _baseUrl);

  FleetOpsClient get fleetOps =>
      _fleetOps ??= FleetOpsClient(_dio, baseUrl: _baseUrl);

  LabelsClient get labels => _labels ??= LabelsClient(_dio, baseUrl: _baseUrl);

  NetworkClient get network =>
      _network ??= NetworkClient(_dio, baseUrl: _baseUrl);

  NotificationsClient get notifications =>
      _notifications ??= NotificationsClient(_dio, baseUrl: _baseUrl);

  OutboxClient get outbox => _outbox ??= OutboxClient(_dio, baseUrl: _baseUrl);

  PlanningClient get planning =>
      _planning ??= PlanningClient(_dio, baseUrl: _baseUrl);

  SapConnectorClient get sapConnector =>
      _sapConnector ??= SapConnectorClient(_dio, baseUrl: _baseUrl);

  SettingsClient get settings =>
      _settings ??= SettingsClient(_dio, baseUrl: _baseUrl);

  TrackingClient get tracking =>
      _tracking ??= TrackingClient(_dio, baseUrl: _baseUrl);

  PromiseClient get promise =>
      _promise ??= PromiseClient(_dio, baseUrl: _baseUrl);

  CatalogClient get catalog =>
      _catalog ??= CatalogClient(_dio, baseUrl: _baseUrl);

  AccessClient get access => _access ??= AccessClient(_dio, baseUrl: _baseUrl);

  TelemetryClient get telemetry =>
      _telemetry ??= TelemetryClient(_dio, baseUrl: _baseUrl);

  AuthClient get auth => _auth ??= AuthClient(_dio, baseUrl: _baseUrl);

  SellersClient get sellers =>
      _sellers ??= SellersClient(_dio, baseUrl: _baseUrl);

  PaymentsClient get payments =>
      _payments ??= PaymentsClient(_dio, baseUrl: _baseUrl);

  InboundClient get inbound =>
      _inbound ??= InboundClient(_dio, baseUrl: _baseUrl);

  InventoryClient get inventory =>
      _inventory ??= InventoryClient(_dio, baseUrl: _baseUrl);

  ProcurementClient get procurement =>
      _procurement ??= ProcurementClient(_dio, baseUrl: _baseUrl);

  CustomsClient get customs =>
      _customs ??= CustomsClient(_dio, baseUrl: _baseUrl);

  TreasuryClient get treasury =>
      _treasury ??= TreasuryClient(_dio, baseUrl: _baseUrl);

  ReplenishmentClient get replenishment =>
      _replenishment ??= ReplenishmentClient(_dio, baseUrl: _baseUrl);

  AppStaffMessagingClient get appStaffMessaging =>
      _appStaffMessaging ??= AppStaffMessagingClient(_dio, baseUrl: _baseUrl);

  WarehouseClient get warehouse =>
      _warehouse ??= WarehouseClient(_dio, baseUrl: _baseUrl);

  SettlementClient get settlement =>
      _settlement ??= SettlementClient(_dio, baseUrl: _baseUrl);

  ReturnsClient get returns =>
      _returns ??= ReturnsClient(_dio, baseUrl: _baseUrl);

  SellerPortalClient get sellerPortal =>
      _sellerPortal ??= SellerPortalClient(_dio, baseUrl: _baseUrl);

  CartClient get cart => _cart ??= CartClient(_dio, baseUrl: _baseUrl);

  OrdersClient get orders => _orders ??= OrdersClient(_dio, baseUrl: _baseUrl);

  PricingClient get pricing =>
      _pricing ??= PricingClient(_dio, baseUrl: _baseUrl);

  AccountsClient get accounts =>
      _accounts ??= AccountsClient(_dio, baseUrl: _baseUrl);

  PromotionsClient get promotions =>
      _promotions ??= PromotionsClient(_dio, baseUrl: _baseUrl);

  InvoicingClient get invoicing =>
      _invoicing ??= InvoicingClient(_dio, baseUrl: _baseUrl);

  SearchClient get search => _search ??= SearchClient(_dio, baseUrl: _baseUrl);

  StaffClient get staff => _staff ??= StaffClient(_dio, baseUrl: _baseUrl);

  CompensationClient get compensation =>
      _compensation ??= CompensationClient(_dio, baseUrl: _baseUrl);
}
