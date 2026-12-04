//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'department_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DepartmentDTO {
  /// Returns a new [DepartmentDTO] instance.
  DepartmentDTO({

     this.id,

     this.name,

     this.description,

     this.contactEmail,

     this.contactPhone,

     this.active,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'contactEmail',
    required: false,
    includeIfNull: false,
  )


  final String? contactEmail;



  @JsonKey(
    
    name: r'contactPhone',
    required: false,
    includeIfNull: false,
  )


  final String? contactPhone;



  @JsonKey(
    
    name: r'active',
    required: false,
    includeIfNull: false,
  )


  final bool? active;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DepartmentDTO &&
      other.id == id &&
      other.name == name &&
      other.description == description &&
      other.contactEmail == contactEmail &&
      other.contactPhone == contactPhone &&
      other.active == active;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        description.hashCode +
        contactEmail.hashCode +
        contactPhone.hashCode +
        active.hashCode;

  factory DepartmentDTO.fromJson(Map<String, dynamic> json) => _$DepartmentDTOFromJson(json);

  Map<String, dynamic> toJson() => _$DepartmentDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

