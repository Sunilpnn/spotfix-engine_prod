// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$LocationDTOCWProxy {
  LocationDTO id(int? id);

  LocationDTO addressText(String addressText);

  LocationDTO landmark(String? landmark);

  LocationDTO latitude(double? latitude);

  LocationDTO longitude(double? longitude);

  LocationDTO ward(WardDTO ward);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `LocationDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// LocationDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  LocationDTO call({
    int? id,
    String addressText,
    String? landmark,
    double? latitude,
    double? longitude,
    WardDTO ward,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfLocationDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfLocationDTO.copyWith.fieldName(...)`
class _$LocationDTOCWProxyImpl implements _$LocationDTOCWProxy {
  const _$LocationDTOCWProxyImpl(this._value);

  final LocationDTO _value;

  @override
  LocationDTO id(int? id) => this(id: id);

  @override
  LocationDTO addressText(String addressText) => this(addressText: addressText);

  @override
  LocationDTO landmark(String? landmark) => this(landmark: landmark);

  @override
  LocationDTO latitude(double? latitude) => this(latitude: latitude);

  @override
  LocationDTO longitude(double? longitude) => this(longitude: longitude);

  @override
  LocationDTO ward(WardDTO ward) => this(ward: ward);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `LocationDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// LocationDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  LocationDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? addressText = const $CopyWithPlaceholder(),
    Object? landmark = const $CopyWithPlaceholder(),
    Object? latitude = const $CopyWithPlaceholder(),
    Object? longitude = const $CopyWithPlaceholder(),
    Object? ward = const $CopyWithPlaceholder(),
  }) {
    return LocationDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      addressText: addressText == const $CopyWithPlaceholder()
          ? _value.addressText
          // ignore: cast_nullable_to_non_nullable
          : addressText as String,
      landmark: landmark == const $CopyWithPlaceholder()
          ? _value.landmark
          // ignore: cast_nullable_to_non_nullable
          : landmark as String?,
      latitude: latitude == const $CopyWithPlaceholder()
          ? _value.latitude
          // ignore: cast_nullable_to_non_nullable
          : latitude as double?,
      longitude: longitude == const $CopyWithPlaceholder()
          ? _value.longitude
          // ignore: cast_nullable_to_non_nullable
          : longitude as double?,
      ward: ward == const $CopyWithPlaceholder()
          ? _value.ward
          // ignore: cast_nullable_to_non_nullable
          : ward as WardDTO,
    );
  }
}

extension $LocationDTOCopyWith on LocationDTO {
  /// Returns a callable class that can be used as follows: `instanceOfLocationDTO.copyWith(...)` or like so:`instanceOfLocationDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$LocationDTOCWProxy get copyWith => _$LocationDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationDTO _$LocationDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('LocationDTO', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['addressText', 'ward']);
      final val = LocationDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        addressText: $checkedConvert('addressText', (v) => v as String),
        landmark: $checkedConvert('landmark', (v) => v as String?),
        latitude: $checkedConvert('latitude', (v) => (v as num?)?.toDouble()),
        longitude: $checkedConvert('longitude', (v) => (v as num?)?.toDouble()),
        ward: $checkedConvert(
          'ward',
          (v) => WardDTO.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$LocationDTOToJson(LocationDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'addressText': instance.addressText,
      'landmark': ?instance.landmark,
      'latitude': ?instance.latitude,
      'longitude': ?instance.longitude,
      'ward': instance.ward.toJson(),
    };
