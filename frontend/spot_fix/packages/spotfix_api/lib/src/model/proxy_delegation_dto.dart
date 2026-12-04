//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:spotfix_api/src/model/ward_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'proxy_delegation_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProxyDelegationDTO {
  /// Returns a new [ProxyDelegationDTO] instance.
  ProxyDelegationDTO({

     this.id,

    required  this.scope,

     this.category,

    required  this.delegatedDate,

     this.expiryDate,

    required  this.active,

    required  this.ward,

    required  this.delegator,

    required  this.delegatee,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'scope',
    required: true,
    includeIfNull: false,
  )


  final ProxyDelegationDTOScopeEnum scope;



  @JsonKey(
    
    name: r'category',
    required: false,
    includeIfNull: false,
  )


  final ProxyDelegationDTOCategoryEnum? category;



  @JsonKey(
    
    name: r'delegatedDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime delegatedDate;



  @JsonKey(
    
    name: r'expiryDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? expiryDate;



  @JsonKey(
    
    name: r'active',
    required: true,
    includeIfNull: false,
  )


  final bool active;



  @JsonKey(
    
    name: r'ward',
    required: true,
    includeIfNull: false,
  )


  final WardDTO ward;



  @JsonKey(
    
    name: r'delegator',
    required: true,
    includeIfNull: false,
  )


  final UserDTO delegator;



  @JsonKey(
    
    name: r'delegatee',
    required: true,
    includeIfNull: false,
  )


  final UserDTO delegatee;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProxyDelegationDTO &&
      other.id == id &&
      other.scope == scope &&
      other.category == category &&
      other.delegatedDate == delegatedDate &&
      other.expiryDate == expiryDate &&
      other.active == active &&
      other.ward == ward &&
      other.delegator == delegator &&
      other.delegatee == delegatee;

    @override
    int get hashCode =>
        id.hashCode +
        scope.hashCode +
        category.hashCode +
        delegatedDate.hashCode +
        expiryDate.hashCode +
        active.hashCode +
        ward.hashCode +
        delegator.hashCode +
        delegatee.hashCode;

  factory ProxyDelegationDTO.fromJson(Map<String, dynamic> json) => _$ProxyDelegationDTOFromJson(json);

  Map<String, dynamic> toJson() => _$ProxyDelegationDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum ProxyDelegationDTOScopeEnum {
@JsonValue(r'ALL')
ALL(r'ALL'),
@JsonValue(r'CATEGORY_SPECIFIC')
CATEGORY_SPECIFIC(r'CATEGORY_SPECIFIC');

const ProxyDelegationDTOScopeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum ProxyDelegationDTOCategoryEnum {
@JsonValue(r'ROAD_DAMAGE')
ROAD_DAMAGE(r'ROAD_DAMAGE'),
@JsonValue(r'WATER_SUPPLY')
WATER_SUPPLY(r'WATER_SUPPLY'),
@JsonValue(r'STREET_LIGHT')
STREET_LIGHT(r'STREET_LIGHT'),
@JsonValue(r'DRAINAGE')
DRAINAGE(r'DRAINAGE'),
@JsonValue(r'GARBAGE')
GARBAGE(r'GARBAGE'),
@JsonValue(r'ELECTRICITY')
ELECTRICITY(r'ELECTRICITY'),
@JsonValue(r'TREE')
TREE(r'TREE'),
@JsonValue(r'HEALTH_AND_SANITATION')
HEALTH_AND_SANITATION(r'HEALTH_AND_SANITATION'),
@JsonValue(r'PUBLIC_INFRASTRUCTURE')
PUBLIC_INFRASTRUCTURE(r'PUBLIC_INFRASTRUCTURE'),
@JsonValue(r'OTHER')
OTHER(r'OTHER');

const ProxyDelegationDTOCategoryEnum(this.value);

final String value;

@override
String toString() => value;
}


