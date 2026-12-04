// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_member_rating_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WardMemberRatingDTOCWProxy {
  WardMemberRatingDTO id(int? id);

  WardMemberRatingDTO ratingScore(int ratingScore);

  WardMemberRatingDTO responsivenessScore(int? responsivenessScore);

  WardMemberRatingDTO executionScore(int? executionScore);

  WardMemberRatingDTO feedback(String? feedback);

  WardMemberRatingDTO createdDate(DateTime createdDate);

  WardMemberRatingDTO wardTenure(WardTenureDTO wardTenure);

  WardMemberRatingDTO citizen(UserDTO citizen);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WardMemberRatingDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WardMemberRatingDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WardMemberRatingDTO call({
    int? id,
    int ratingScore,
    int? responsivenessScore,
    int? executionScore,
    String? feedback,
    DateTime createdDate,
    WardTenureDTO wardTenure,
    UserDTO citizen,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfWardMemberRatingDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfWardMemberRatingDTO.copyWith.fieldName(...)`
class _$WardMemberRatingDTOCWProxyImpl implements _$WardMemberRatingDTOCWProxy {
  const _$WardMemberRatingDTOCWProxyImpl(this._value);

  final WardMemberRatingDTO _value;

  @override
  WardMemberRatingDTO id(int? id) => this(id: id);

  @override
  WardMemberRatingDTO ratingScore(int ratingScore) =>
      this(ratingScore: ratingScore);

  @override
  WardMemberRatingDTO responsivenessScore(int? responsivenessScore) =>
      this(responsivenessScore: responsivenessScore);

  @override
  WardMemberRatingDTO executionScore(int? executionScore) =>
      this(executionScore: executionScore);

  @override
  WardMemberRatingDTO feedback(String? feedback) => this(feedback: feedback);

  @override
  WardMemberRatingDTO createdDate(DateTime createdDate) =>
      this(createdDate: createdDate);

  @override
  WardMemberRatingDTO wardTenure(WardTenureDTO wardTenure) =>
      this(wardTenure: wardTenure);

  @override
  WardMemberRatingDTO citizen(UserDTO citizen) => this(citizen: citizen);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `WardMemberRatingDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// WardMemberRatingDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  WardMemberRatingDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? ratingScore = const $CopyWithPlaceholder(),
    Object? responsivenessScore = const $CopyWithPlaceholder(),
    Object? executionScore = const $CopyWithPlaceholder(),
    Object? feedback = const $CopyWithPlaceholder(),
    Object? createdDate = const $CopyWithPlaceholder(),
    Object? wardTenure = const $CopyWithPlaceholder(),
    Object? citizen = const $CopyWithPlaceholder(),
  }) {
    return WardMemberRatingDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      ratingScore: ratingScore == const $CopyWithPlaceholder()
          ? _value.ratingScore
          // ignore: cast_nullable_to_non_nullable
          : ratingScore as int,
      responsivenessScore: responsivenessScore == const $CopyWithPlaceholder()
          ? _value.responsivenessScore
          // ignore: cast_nullable_to_non_nullable
          : responsivenessScore as int?,
      executionScore: executionScore == const $CopyWithPlaceholder()
          ? _value.executionScore
          // ignore: cast_nullable_to_non_nullable
          : executionScore as int?,
      feedback: feedback == const $CopyWithPlaceholder()
          ? _value.feedback
          // ignore: cast_nullable_to_non_nullable
          : feedback as String?,
      createdDate: createdDate == const $CopyWithPlaceholder()
          ? _value.createdDate
          // ignore: cast_nullable_to_non_nullable
          : createdDate as DateTime,
      wardTenure: wardTenure == const $CopyWithPlaceholder()
          ? _value.wardTenure
          // ignore: cast_nullable_to_non_nullable
          : wardTenure as WardTenureDTO,
      citizen: citizen == const $CopyWithPlaceholder()
          ? _value.citizen
          // ignore: cast_nullable_to_non_nullable
          : citizen as UserDTO,
    );
  }
}

extension $WardMemberRatingDTOCopyWith on WardMemberRatingDTO {
  /// Returns a callable class that can be used as follows: `instanceOfWardMemberRatingDTO.copyWith(...)` or like so:`instanceOfWardMemberRatingDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WardMemberRatingDTOCWProxy get copyWith =>
      _$WardMemberRatingDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WardMemberRatingDTO _$WardMemberRatingDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('WardMemberRatingDTO', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'ratingScore',
          'createdDate',
          'wardTenure',
          'citizen',
        ],
      );
      final val = WardMemberRatingDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        ratingScore: $checkedConvert('ratingScore', (v) => (v as num).toInt()),
        responsivenessScore: $checkedConvert(
          'responsivenessScore',
          (v) => (v as num?)?.toInt(),
        ),
        executionScore: $checkedConvert(
          'executionScore',
          (v) => (v as num?)?.toInt(),
        ),
        feedback: $checkedConvert('feedback', (v) => v as String?),
        createdDate: $checkedConvert(
          'createdDate',
          (v) => DateTime.parse(v as String),
        ),
        wardTenure: $checkedConvert(
          'wardTenure',
          (v) => WardTenureDTO.fromJson(v as Map<String, dynamic>),
        ),
        citizen: $checkedConvert(
          'citizen',
          (v) => UserDTO.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$WardMemberRatingDTOToJson(
  WardMemberRatingDTO instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'ratingScore': instance.ratingScore,
  'responsivenessScore': ?instance.responsivenessScore,
  'executionScore': ?instance.executionScore,
  'feedback': ?instance.feedback,
  'createdDate': instance.createdDate.toIso8601String(),
  'wardTenure': instance.wardTenure.toJson(),
  'citizen': instance.citizen.toJson(),
};
