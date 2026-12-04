//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/grama_panchayat_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ward_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WardDTO {
  /// Returns a new [WardDTO] instance.
  WardDTO({

     this.id,

    required  this.wardNumber,

    required  this.name,

    required  this.delimitationYear,

     this.totalVoters,

     this.description,

    required  this.panchayat,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



          // minimum: 1
          // maximum: 50
  @JsonKey(
    
    name: r'wardNumber',
    required: true,
    includeIfNull: false,
  )


  final int wardNumber;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'delimitationYear',
    required: true,
    includeIfNull: false,
  )


  final int delimitationYear;



          // minimum: 0
  @JsonKey(
    
    name: r'totalVoters',
    required: false,
    includeIfNull: false,
  )


  final int? totalVoters;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'panchayat',
    required: true,
    includeIfNull: false,
  )


  final GramaPanchayatDTO panchayat;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WardDTO &&
      other.id == id &&
      other.wardNumber == wardNumber &&
      other.name == name &&
      other.delimitationYear == delimitationYear &&
      other.totalVoters == totalVoters &&
      other.description == description &&
      other.panchayat == panchayat;

    @override
    int get hashCode =>
        id.hashCode +
        wardNumber.hashCode +
        name.hashCode +
        delimitationYear.hashCode +
        totalVoters.hashCode +
        description.hashCode +
        panchayat.hashCode;

  factory WardDTO.fromJson(Map<String, dynamic> json) => _$WardDTOFromJson(json);

  Map<String, dynamic> toJson() => _$WardDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

