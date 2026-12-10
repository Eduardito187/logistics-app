import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/carrier_repository_impl.dart';
import '../models/carrier_corridor.dart';
import '../repositories/carrier_repository.dart';

/// Query: corredores con tarifa del transportista (catálogo del backend).
class ListCarrierCorridors {
  const ListCarrierCorridors(this._repo);

  final CarrierRepository _repo;

  Future<List<CarrierCorridor>> call(String carrierId) =>
      _repo.listCorridors(carrierId);
}

final listCarrierCorridorsProvider = Provider<ListCarrierCorridors>(
  (ref) => ListCarrierCorridors(ref.watch(carrierRepositoryProvider)),
);
