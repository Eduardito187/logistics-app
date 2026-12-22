// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/accepted_envelope.dart';
import '../models/customs_document.dart';
import '../models/get_integrations_customs_bonded_entries_bonded_entry_id_response.dart';
import '../models/get_integrations_customs_bonded_entries_response.dart';
import '../models/integrations_customs_bonded_entries_bonded_entry_id_cancel_request_body.dart';
import '../models/integrations_customs_bonded_entries_bonded_entry_id_nationalize_request_body.dart';
import '../models/register_bonded_entry_request.dart';
import '../models/status10.dart';

part 'customs_client.g.dart';

@RestApi()
abstract class CustomsClient {
  factory CustomsClient(Dio dio, {String? baseUrl}) = _CustomsClient;

  /// Register a bonded-warehouse entry (transitory import regime)
  @POST('/integrations/customs/bonded-entries')
  Future<AcceptedEnvelope> registerBondedEntry({
    @Body() required RegisterBondedEntryRequest body,
  });

  /// List bonded-warehouse entries
  @GET('/integrations/customs/bonded-entries')
  Future<GetIntegrationsCustomsBondedEntriesResponse> listBondedEntries({
    @Query('status') Status10? status,
    @Query('bonded_node_id') String? bondedNodeId,
  });

  /// Get a bonded-warehouse entry
  @GET('/integrations/customs/bonded-entries/{bondedEntryId}')
  Future<GetIntegrationsCustomsBondedEntriesBondedEntryIdResponse>
  getBondedEntry({@Path('bondedEntryId') required String bondedEntryId});

  /// Attach a customs document to a bonded entry
  @POST('/integrations/customs/bonded-entries/{bondedEntryId}/documents')
  Future<AcceptedEnvelope> attachCustomsDocument({
    @Path('bondedEntryId') required String bondedEntryId,
    @Body() required CustomsDocument body,
  });

  /// Nationalize a bonded entry (goods become owned stock at destination)
  @POST('/integrations/customs/bonded-entries/{bondedEntryId}/nationalize')
  Future<AcceptedEnvelope> nationalizeBondedEntry({
    @Path('bondedEntryId') required String bondedEntryId,
    @Body()
    IntegrationsCustomsBondedEntriesBondedEntryIdNationalizeRequestBody? body,
  });

  /// Cancel a bonded entry
  @POST('/integrations/customs/bonded-entries/{bondedEntryId}/cancel')
  Future<AcceptedEnvelope> cancelBondedEntry({
    @Path('bondedEntryId') required String bondedEntryId,
    @Body()
    required IntegrationsCustomsBondedEntriesBondedEntryIdCancelRequestBody
    body,
  });
}
