//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:spotfix_api/src/model/ward_dto.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'location_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LocationDTO {
  /// Returns a new [LocationDTO] instance.
  LocationDTO({

     this.id,

    required  this.addressText,

     this.landmark,

     this.latitude,

     this.longitude,

    required  this.ward,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final int? id;



  @JsonKey(
    
    name: r'addressText',
    required: true,
    includeIfNull: false,
  )


  final String addressText;



  @JsonKey(
    
    name: r'landmark',
    required: false,
    includeIfNull: false,
  )


  final String? landmark;



          // minimum: -90
          // maximum: 90
  @JsonKey(
    
    name: r'latitude',
    required: false,
    includeIfNull: false,
  )


  final double? latitude;



          // minimum: -180
          // maximum: 180
  @JsonKey(
    
    name: r'longitude',
    required: false,
    includeIfNull: false,
  )


  final double? longitude;



  @JsonKey(
    
    name: r'ward',
    required: true,
    includeIfNull: false,
  )


  final WardDTO ward;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LocationDTO &&
      other.id == id &&
      other.addressText == addressText &&
      other.landmark == landmark &&
      other.latitude == latitude &&
      other.longitude == longitude &&
      other.ward == ward;

    @override
    int get hashCode =>
        id.hashCode +
        addressText.hashCode +
        landmark.hashCode +
        latitude.hashCode +
        longitude.hashCode +
        ward.hashCode;

  factory LocationDTO.fromJson(Map<String, dynamic> json) => _$LocationDTOFromJson(json);

  Map<String, dynamic> toJson() => _$LocationDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

