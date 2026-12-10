import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/shipment_actions_repository_impl.dart';
import '../cod_result.dart';
import '../repositories/shipment_actions_repository.dart';

/// Command: fija (o limpia) el monto de cobro contra entrega de un envío.
class SetCod {
  const SetCod(this._repo);

  final ShipmentActionsRepository _repo;

  Future<CodResult> call({
    required String shipmentId,
    int? codAmountCents,
    String? codCurrency,
  }) => _repo.setCod(
    shipmentId: shipmentId,
    codAmountCents: codAmountCents,
    codCurrency: codCurrency,
  );
}

final setCodProvider = Provider<SetCod>(
  (ref) => SetCod(ref.watch(shipmentActionsRepositoryProvider)),
);
