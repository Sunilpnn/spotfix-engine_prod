// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LocationDTO extends LocationDTO {
  @override
  final int? id;
  @override
  final String addressText;
  @override
  final String? landmark;
  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  final WardDTO ward;

  factory _$LocationDTO([void Function(LocationDTOBuilder)? updates]) =>
      (LocationDTOBuilder()..update(updates))._build();

  _$LocationDTO._(
      {this.id,
      required this.addressText,
      this.landmark,
      this.latitude,
      this.longitude,
      required this.ward})
      : super._();
  @override
  LocationDTO rebuild(void Function(LocationDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LocationDTOBuilder toBuilder() => LocationDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LocationDTO &&
        id == other.id &&
        addressText == other.addressText &&
        landmark == other.landmark &&
        latitude == other.latitude &&
        longitude == other.longitude &&
        ward == other.ward;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, addressText.hashCode);
    _$hash = $jc(_$hash, landmark.hashCode);
    _$hash = $jc(_$hash, latitude.hashCode);
    _$hash = $jc(_$hash, longitude.hashCode);
    _$hash = $jc(_$hash, ward.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LocationDTO')
          ..add('id', id)
          ..add('addressText', addressText)
          ..add('landmark', landmark)
          ..add('latitude', latitude)
          ..add('longitude', longitude)
          ..add('ward', ward))
        .toString();
  }
}

class LocationDTOBuilder implements Builder<LocationDTO, LocationDTOBuilder> {
  _$LocationDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _addressText;
  String? get addressText => _$this._addressText;
  set addressText(String? addressText) => _$this._addressText = addressText;

  String? _landmark;
  String? get landmark => _$this._landmark;
  set landmark(String? landmark) => _$this._landmark = landmark;

  double? _latitude;
  double? get latitude => _$this._latitude;
  set latitude(double? latitude) => _$this._latitude = latitude;

  double? _longitude;
  double? get longitude => _$this._longitude;
  set longitude(double? longitude) => _$this._longitude = longitude;

  WardDTOBuilder? _ward;
  WardDTOBuilder get ward => _$this._ward ??= WardDTOBuilder();
  set ward(WardDTOBuilder? ward) => _$this._ward = ward;

  LocationDTOBuilder() {
    LocationDTO._defaults(this);
  }

  LocationDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _addressText = $v.addressText;
      _landmark = $v.landmark;
      _latitude = $v.latitude;
      _longitude = $v.longitude;
      _ward = $v.ward.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LocationDTO other) {
    _$v = other as _$LocationDTO;
  }

  @override
  void update(void Function(LocationDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LocationDTO build() => _build();

  _$LocationDTO _build() {
    _$LocationDTO _$result;
    try {
      _$result = _$v ??
          _$LocationDTO._(
            id: id,
            addressText: BuiltValueNullFieldError.checkNotNull(
                addressText, r'LocationDTO', 'addressText'),
            landmark: landmark,
            latitude: latitude,
            longitude: longitude,
            ward: ward.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'ward';
        ward.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'LocationDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
