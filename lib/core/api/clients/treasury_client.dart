// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/accepted_envelope.dart';
import '../models/get_integrations_treasury_cash_sessions_cash_session_id_response.dart';
import '../models/get_integrations_treasury_cash_sessions_response.dart';
import '../models/reconcile_cash_session_request.dart';
import '../models/status3.dart';

part 'treasury_client.g.dart';

@RestApi()
abstract class TreasuryClient {
  factory TreasuryClient(Dio dio, {String? baseUrl}) = _TreasuryClient;

  /// List cash sessions (COD by actor and day)
  @GET('/integrations/treasury/cash-sessions')
  Future<GetIntegrationsTreasuryCashSessionsResponse> listCashSessions({
    @Query('actor_id') String? actorId,
    @Query('date') DateTime? date,
    @Query('status') Status3? status,
  });

  /// Get a cash session
  @GET('/integrations/treasury/cash-sessions/{cashSessionId}')
  Future<GetIntegrationsTreasuryCashSessionsCashSessionIdResponse>
  getCashSession({@Path('cashSessionId') required String cashSessionId});

  /// Reconcile a cash session (office declares counted cash)
  @POST('/integrations/treasury/cash-sessions/{cashSessionId}/reconcile')
  Future<AcceptedEnvelope> reconcileCashSession({
    @Path('cashSessionId') required String cashSessionId,
    @Body() required ReconcileCashSessionRequest body,
  });
}
