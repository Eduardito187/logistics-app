// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/get_integrations_compensation_cases_case_id_response.dart';
import '../models/hold_voucher_request.dart';
import '../models/open_compensation_case_request.dart';
import '../models/post_integrations_compensation_cases_response.dart';
import '../models/post_integrations_vouchers_code_hold_response.dart';
import '../models/post_integrations_vouchers_code_redeem_response.dart';
import '../models/post_integrations_vouchers_code_release_response.dart';
import '../models/post_integrations_vouchers_validate_response.dart';
import '../models/redeem_voucher_request.dart';
import '../models/validate_voucher_request.dart';

part 'compensation_client.g.dart';

@RestApi()
abstract class CompensationClient {
  factory CompensationClient(Dio dio, {String? baseUrl}) = _CompensationClient;

  /// Validate a compensation voucher (POS/checkout).
  ///
  /// Always 200 with the validity projection. An invalid, unknown or foreign code returns valid:false with a generic reason (no information is leaked to code-guessing; the decision is taken by the query). Fraud mitigation.
  @POST('/integrations/vouchers/validate')
  Future<PostIntegrationsVouchersValidateResponse> validateVoucher({
    @Body() required ValidateVoucherRequest body,
  });

  /// Hold a voucher temporarily for an in-progress POS sale.
  ///
  /// 202 if held; 409 if already held by another live sale or not redeemable; 404 (generic) if the code does not exist or is malformed. Default ttl comes from the voucher policy.
  @POST('/integrations/vouchers/{code}/hold')
  Future<PostIntegrationsVouchersCodeHoldResponse> holdVoucher({
    @Path('code') required String code,
    @Body() HoldVoucherRequest? body,
  });

  /// Redeem a single-use voucher from the POS.
  ///
  /// Idempotent by sale_ref: retrying the same redemption with the same reference returns 202 again without charging twice. A second redemption with a DIFFERENT reference gives 409 (already redeemed). Expired voucher gives 410; voided/foreign gives 409; unknown or malformed code gives generic 404; invalid amount gives 422.
  @POST('/integrations/vouchers/{code}/redeem')
  Future<PostIntegrationsVouchersCodeRedeemResponse> redeemVoucher({
    @Path('code') required String code,
    @Body() required RedeemVoucherRequest body,
  });

  /// Release a voucher hold without redeeming it.
  ///
  /// The POS cancelled the sale. 202 as long as the voucher exists; generic 404 if the code does not exist or is malformed.
  @POST('/integrations/vouchers/{code}/release')
  Future<PostIntegrationsVouchersCodeReleaseResponse> releaseVoucherHold({
    @Path('code') required String code,
  });

  /// Open a manual compensation case (call center / supervisor).
  ///
  /// 202 (asynchronous write via outbox); idempotency by key is guaranteed by the handler (reopening the same case does not create another). A violated business rule (invalid trigger/scope, inconsistent base) gives 422. The proposer comes from the body or, if absent, from the authenticated user (four-eyes on approval).
  @POST('/integrations/compensation/cases')
  Future<PostIntegrationsCompensationCasesResponse> openCompensationCase({
    @Body() required OpenCompensationCaseRequest body,
  });

  /// Get a compensation case by id.
  ///
  /// 200 with the read projection (readable amounts, lines with product name + SKU, calculation trace); 404 if it does not exist or the id is malformed.
  @GET('/integrations/compensation/cases/{caseId}')
  Future<GetIntegrationsCompensationCasesCaseIdResponse> getCompensationCase({
    @Path('caseId') required String caseId,
  });
}
