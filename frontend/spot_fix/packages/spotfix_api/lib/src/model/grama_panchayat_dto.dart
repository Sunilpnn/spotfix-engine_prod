//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'grama_panchayat_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GramaPanchayatDTO {
  /// Returns a new [GramaPanchayatDTO] instance.
  GramaPanchayatDTO({

     this.id,

    required  this.name,

    required  this.lsgdCode,

    required  this.district,

     this.block,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'lsgdCode',
    required: true,
    includeIfNull: false,
  )


  final String lsgdCode;



  @JsonKey(
    
    name: r'district',
    required: true,
    includeIfNull: false,
  )


  final String district;



  @JsonKey(
    
    name: r'block',
    required: false,
    includeIfNull: false,
  )


  final String? block;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GramaPanchayatDTO &&
      other.id == id &&
      other.name == name &&
      other.lsgdCode == lsgdCode &&
      other.district == district &&
      other.block == block;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        lsgdCode.hashCode +
        district.hashCode +
        block.hashCode;

  factory GramaPanchayatDTO.fromJson(Map<String, dynamic> json) => _$GramaPanchayatDTOFromJson(json);

  Map<String, dynamic> toJson() => _$GramaPanchayatDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

