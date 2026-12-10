import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/models/daily_kpis.dart';
import '../../../../core/api/models/reschedule_shipments_request.dart';
import '../../../../core/api/models/reschedule_shipments_result.dart';
import '../../../../core/api/models/shipment_summary.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_client.dart';
import '../../domain/cod_result.dart';
import '../../domain/service_level.dart';
import '../../domain/service_level_result.dart';

/// Única clase de estas acciones que toca `logisticsApiProvider` / `dioProvider`.
///
/// Reprogramación, KPIs diarios y resumen de envíos usan el cliente generado
/// (`ShipmentsClient`). Nivel de servicio y cobro contra entrega van por Dio
/// directo: el cliente generado todavía no expone esos dos endpoints (`PUT
/// service-level` / `PUT cod`). Las respuestas se leen con los modelos del
/// dominio y el error de red se normaliza a [ApiException].
class ShipmentActionsRemoteDataSource {
  ShipmentActionsRemoteDataSource(this._ref);

  final Ref _ref;

  /// `PUT /app/shipments/{shipment}/service-level`.
  Future<ServiceLevelResult> setServiceLevel({
    required String shipmentId,
    required ServiceLevel serviceLevel,
    int? slaMinutes,
  }) async {
    try {
      final response = await _ref
          .read(dioProvider)
          .put<Map<String, Object?>>(
            '/app/shipments/$shipmentId/service-level',
            data: <String, Object?>{
              'service_level': serviceLevel.api,
              'sla_minutes': ?slaMinutes,
            },
          );
      final data = response.data?['data'];
      return ServiceLevelResult.fromJson(
        data is Map ? data.cast<String, Object?>() : const {},
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// `PUT /app/shipments/{shipment}/cod`. Monto nulo se manda como 0 (limpia el
  /// cobro): el backend acepta 0 para quitarlo y así no depende de enviar un
  /// `null` explícito (que el interceptor que limpia nulos del cuerpo quitaría).
  Future<CodResult> setCod({
    required String shipmentId,
    int? codAmountCents,
    String? codCurrency,
  }) async {
    try {
      final response = await _ref
          .read(dioProvider)
          .put<Map<String, Object?>>(
            '/app/shipments/$shipmentId/cod',
            data: <String, Object?>{
              'cod_amount_cents': codAmountCents ?? 0,
              if (codCurrency != null && codCurrency.isNotEmpty)
                'cod_currency': codCurrency,
            },
          );
      final data = response.data?['data'];
      return CodResult.fromJson(
        data is Map ? data.cast<String, Object?>() : const {},
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// `POST /app/shipments/reschedule/preview`.
  Future<RescheduleShipmentsResult> previewReschedule(
    RescheduleShipmentsRequest request,
  ) async {
    try {
      final response = await _ref
          .read(logisticsApiProvider)
          .shipments
          .previewRescheduleShipments(body: request);
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// `POST /app/shipments/reschedule`.
  Future<RescheduleShipmentsResult> applyReschedule(
    RescheduleShipmentsRequest request,
  ) async {
    try {
      final response = await _ref
          .read(logisticsApiProvider)
          .shipments
          .rescheduleShipments(body: request);
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// `GET /app/kpis/daily`.
  Future<DailyKpis> getDailyKpis({
    DateTime? date,
    String? nodeId,
    String? vehicleId,
    String? driverId,
  }) async {
    try {
      final response = await _ref
          .read(logisticsApiProvider)
          .shipments
          .getDailyKpis(
            date: date,
            nodeId: nodeId,
            vehicleId: vehicleId,
            driverId: driverId,
          );
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// `GET /app/shipments/summary`.
  Future<ShipmentSummary> getShipmentSummary({DateTime? date}) async {
    try {
      final response = await _ref
          .read(logisticsApiProvider)
          .shipments
          .getShipmentSummary(date: date);
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final shipmentActionsRemoteDataSourceProvider =
    Provider<ShipmentActionsRemoteDataSource>(
      ShipmentActionsRemoteDataSource.new,
    );
