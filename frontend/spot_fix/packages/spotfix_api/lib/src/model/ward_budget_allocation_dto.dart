//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/ward_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ward_budget_allocation_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WardBudgetAllocationDTO {
  /// Returns a new [WardBudgetAllocationDTO] instance.
  WardBudgetAllocationDTO({

     this.id,

    required  this.financialYear,

    required  this.schemeName,

    required  this.allocatedAmount,

     this.expendedAmount,

    required  this.fundSource,

    required  this.ward,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'financialYear',
    required: true,
    includeIfNull: false,
  )


  final String financialYear;



  @JsonKey(
    
    name: r'schemeName',
    required: true,
    includeIfNull: false,
  )


  final String schemeName;



          // minimum: 0
  @JsonKey(
    
    name: r'allocatedAmount',
    required: true,
    includeIfNull: false,
  )


  final num allocatedAmount;



          // minimum: 0
  @JsonKey(
    
    name: r'expendedAmount',
    required: false,
    includeIfNull: false,
  )


  final num? expendedAmount;



  @JsonKey(
    
    name: r'fundSource',
    required: true,
    includeIfNull: false,
  )


  final WardBudgetAllocationDTOFundSourceEnum fundSource;



  @JsonKey(
    
    name: r'ward',
    required: true,
    includeIfNull: false,
  )


  final WardDTO ward;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WardBudgetAllocationDTO &&
      other.id == id &&
      other.financialYear == financialYear &&
      other.schemeName == schemeName &&
      other.allocatedAmount == allocatedAmount &&
      other.expendedAmount == expendedAmount &&
      other.fundSource == fundSource &&
      other.ward == ward;

    @override
    int get hashCode =>
        id.hashCode +
        financialYear.hashCode +
        schemeName.hashCode +
        allocatedAmount.hashCode +
        expendedAmount.hashCode +
        fundSource.hashCode +
        ward.hashCode;

  factory WardBudgetAllocationDTO.fromJson(Map<String, dynamic> json) => _$WardBudgetAllocationDTOFromJson(json);

  Map<String, dynamic> toJson() => _$WardBudgetAllocationDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum WardBudgetAllocationDTOFundSourceEnum {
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

const WardBudgetAllocationDTOFundSourceEnum(this.value);

final String value;

@override
String toString() => value;
}


