//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/work_plan_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'budget_ledger_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BudgetLedgerDTO {
  /// Returns a new [BudgetLedgerDTO] instance.
  BudgetLedgerDTO({

     this.id,

    required  this.fundSource,

    required  this.sanctionOrderNumber,

    required  this.allocatedAmount,

     this.disbursedAmount,

    required  this.transactionDate,

     this.contractorName,

     this.contractorPanOrGstin,

     this.invoiceUrl,

    required  this.workPlan,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'fundSource',
    required: true,
    includeIfNull: false,
  )


  final BudgetLedgerDTOFundSourceEnum fundSource;



  @JsonKey(
    
    name: r'sanctionOrderNumber',
    required: true,
    includeIfNull: false,
  )


  final String sanctionOrderNumber;



          // minimum: 0
  @JsonKey(
    
    name: r'allocatedAmount',
    required: true,
    includeIfNull: false,
  )


  final num allocatedAmount;



          // minimum: 0
  @JsonKey(
    
    name: r'disbursedAmount',
    required: false,
    includeIfNull: false,
  )


  final num? disbursedAmount;



  @JsonKey(
    
    name: r'transactionDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime transactionDate;



  @JsonKey(
    
    name: r'contractorName',
    required: false,
    includeIfNull: false,
  )


  final String? contractorName;



  @JsonKey(
    
    name: r'contractorPanOrGstin',
    required: false,
    includeIfNull: false,
  )


  final String? contractorPanOrGstin;



  @JsonKey(
    
    name: r'invoiceUrl',
    required: false,
    includeIfNull: false,
  )


  final String? invoiceUrl;



  @JsonKey(
    
    name: r'workPlan',
    required: true,
    includeIfNull: false,
  )


  final WorkPlanDTO workPlan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BudgetLedgerDTO &&
      other.id == id &&
      other.fundSource == fundSource &&
      other.sanctionOrderNumber == sanctionOrderNumber &&
      other.allocatedAmount == allocatedAmount &&
      other.disbursedAmount == disbursedAmount &&
      other.transactionDate == transactionDate &&
      other.contractorName == contractorName &&
      other.contractorPanOrGstin == contractorPanOrGstin &&
      other.invoiceUrl == invoiceUrl &&
      other.workPlan == workPlan;

    @override
    int get hashCode =>
        id.hashCode +
        fundSource.hashCode +
        sanctionOrderNumber.hashCode +
        allocatedAmount.hashCode +
        disbursedAmount.hashCode +
        transactionDate.hashCode +
        contractorName.hashCode +
        contractorPanOrGstin.hashCode +
        invoiceUrl.hashCode +
        workPlan.hashCode;

  factory BudgetLedgerDTO.fromJson(Map<String, dynamic> json) => _$BudgetLedgerDTOFromJson(json);

  Map<String, dynamic> toJson() => _$BudgetLedgerDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum BudgetLedgerDTOFundSourceEnum {
@JsonValue(r'PANCHAYAT_OWN_FUND')
PANCHAYAT_OWN_FUND(r'PANCHAYAT_OWN_FUND'),
@JsonValue(r'STATE_PLAN_FUND')
STATE_PLAN_FUND(r'STATE_PLAN_FUND'),
@JsonValue(r'CFC_GRANT')
CFC_GRANT(r'CFC_GRANT'),
@JsonValue(r'WARD_DEVELOPMENT_FUND')
WARD_DEVELOPMENT_FUND(r'WARD_DEVELOPMENT_FUND'),
@JsonValue(r'CSR_OR_PUBLIC_CONTRIBUTION')
CSR_OR_PUBLIC_CONTRIBUTION(r'CSR_OR_PUBLIC_CONTRIBUTION');

const BudgetLedgerDTOFundSourceEnum(this.value);

final String value;

@override
String toString() => value;
}


