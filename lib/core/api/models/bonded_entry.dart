// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'bonded_entry_regime.dart';
import 'bonded_entry_status.dart';
import 'bonded_line.dart';
import 'customs_document.dart';
import 'customs_exchange_rate.dart';
import 'customs_valuation.dart';

part 'bonded_entry.g.dart';

@JsonSerializable()
class BondedEntry {
  const BondedEntry({
    required this.id,
    required this.reference,
    required this.bondedNodeId,
    required this.destinationWarehouseId,
    required this.currency,
    required this.incoterm,
    required this.supplierId,
    required this.purchaseOrderNumber,
    required this.regime,
    required this.duiNumber,
    required this.customsOffice,
    required this.countryOfOrigin,
    required this.foreignSupplierName,
    required this.deadline,
    required this.status,
    required this.daysToDeadline,
    required this.overdue,
    required this.lines,
    required this.documents,
    required this.valuation,
    required this.exchangeRate,
    required this.duiReferences,
    required this.nationalizedQuantities,
    required this.rejectedQuantities,
    required this.remainingQuantities,
  });

  factory BondedEntry.fromJson(Map<String, Object?> json) =>
      _$BondedEntryFromJson(json);

  final String id;
  final String reference;
  @JsonKey(name: 'bonded_node_id')
  final String bondedNodeId;
  @JsonKey(name: 'destination_warehouse_id')
  final String destinationWarehouseId;
  final String currency;
  final String? incoterm;
  @JsonKey(name: 'supplier_id')
  final String? supplierId;
  @JsonKey(name: 'purchase_order_number')
  final String? purchaseOrderNumber;

  /// Regimen aduanero boliviano (Ola 2).
  final BondedEntryRegime? regime;

  /// Numero de la Declaracion Unica de Importacion (DUI/DIM).
  @JsonKey(name: 'dui_number')
  final String? duiNumber;
  @JsonKey(name: 'customs_office')
  final String? customsOffice;
  @JsonKey(name: 'country_of_origin')
  final String? countryOfOrigin;
  @JsonKey(name: 'foreign_supplier_name')
  final String? foreignSupplierName;
  final DateTime deadline;
  final BondedEntryStatus status;
  @JsonKey(name: 'days_to_deadline')
  final int daysToDeadline;
  final bool overdue;
  final List<BondedLine> lines;
  final List<CustomsDocument> documents;
  final CustomsValuation valuation;
  @JsonKey(name: 'exchange_rate')
  final CustomsExchangeRate? exchangeRate;

  /// Todas las DUI de la entrada (numero + documentos), sin repetir.
  @JsonKey(name: 'dui_references')
  final List<String> duiReferences;

  /// Cantidad nacionalizada por SKU (nacionalizacion parcial).
  @JsonKey(name: 'nationalized_quantities')
  final Map<String, int> nationalizedQuantities;

  /// Cantidad rechazada por SKU.
  @JsonKey(name: 'rejected_quantities')
  final Map<String, int> rejectedQuantities;

  /// Saldo pendiente de nacionalizar por SKU.
  @JsonKey(name: 'remaining_quantities')
  final Map<String, int> remainingQuantities;

  Map<String, Object?> toJson() => _$BondedEntryToJson(this);
}
