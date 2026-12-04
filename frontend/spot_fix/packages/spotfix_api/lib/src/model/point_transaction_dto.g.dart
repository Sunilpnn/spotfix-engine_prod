// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'point_transaction_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PointTransactionDTOCWProxy {
  PointTransactionDTO id(int? id);

  PointTransactionDTO points(int points);

  PointTransactionDTO reason(PointTransactionDTOReasonEnum reason);

  PointTransactionDTO earnedDate(DateTime earnedDate);

  PointTransactionDTO referenceId(int? referenceId);

  PointTransactionDTO user(UserDTO user);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `PointTransactionDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// PointTransactionDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  PointTransactionDTO call({
    int? id,
    int points,
    PointTransactionDTOReasonEnum reason,
    DateTime earnedDate,
    int? referenceId,
    UserDTO user,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfPointTransactionDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfPointTransactionDTO.copyWith.fieldName(...)`
class _$PointTransactionDTOCWProxyImpl implements _$PointTransactionDTOCWProxy {
  const _$PointTransactionDTOCWProxyImpl(this._value);

  final PointTransactionDTO _value;

  @override
  PointTransactionDTO id(int? id) => this(id: id);

  @override
  PointTransactionDTO points(int points) => this(points: points);

  @override
  PointTransactionDTO reason(PointTransactionDTOReasonEnum reason) =>
      this(reason: reason);

  @override
  PointTransactionDTO earnedDate(DateTime earnedDate) =>
      this(earnedDate: earnedDate);

  @override
  PointTransactionDTO referenceId(int? referenceId) =>
      this(referenceId: referenceId);

  @override
  PointTransactionDTO user(UserDTO user) => this(user: user);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `PointTransactionDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// PointTransactionDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  PointTransactionDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? points = const $CopyWithPlaceholder(),
    Object? reason = const $CopyWithPlaceholder(),
    Object? earnedDate = const $CopyWithPlaceholder(),
    Object? referenceId = const $CopyWithPlaceholder(),
    Object? user = const $CopyWithPlaceholder(),
  }) {
    return PointTransactionDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      points: points == const $CopyWithPlaceholder()
          ? _value.points
          // ignore: cast_nullable_to_non_nullable
          : points as int,
      reason: reason == const $CopyWithPlaceholder()
          ? _value.reason
          // ignore: cast_nullable_to_non_nullable
          : reason as PointTransactionDTOReasonEnum,
      earnedDate: earnedDate == const $CopyWithPlaceholder()
          ? _value.earnedDate
          // ignore: cast_nullable_to_non_nullable
          : earnedDate as DateTime,
      referenceId: referenceId == const $CopyWithPlaceholder()
          ? _value.referenceId
          // ignore: cast_nullable_to_non_nullable
          : referenceId as int?,
      user: user == const $CopyWithPlaceholder()
          ? _value.user
          // ignore: cast_nullable_to_non_nullable
          : user as UserDTO,
    );
  }
}

extension $PointTransactionDTOCopyWith on PointTransactionDTO {
  /// Returns a callable class that can be used as follows: `instanceOfPointTransactionDTO.copyWith(...)` or like so:`instanceOfPointTransactionDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PointTransactionDTOCWProxy get copyWith =>
      _$PointTransactionDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PointTransactionDTO _$PointTransactionDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PointTransactionDTO', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['points', 'reason', 'earnedDate', 'user'],
      );
      final val = PointTransactionDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        points: $checkedConvert('points', (v) => (v as num).toInt()),
        reason: $checkedConvert(
          'reason',
          (v) => $enumDecode(_$PointTransactionDTOReasonEnumEnumMap, v),
        ),
        earnedDate: $checkedConvert(
          'earnedDate',
          (v) => DateTime.parse(v as String),
        ),
        referenceId: $checkedConvert(
          'referenceId',
          (v) => (v as num?)?.toInt(),
        ),
        user: $checkedConvert(
          'user',
          (v) => UserDTO.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PointTransactionDTOToJson(
  PointTransactionDTO instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'points': instance.points,
  'reason': _$PointTransactionDTOReasonEnumEnumMap[instance.reason]!,
  'earnedDate': instance.earnedDate.toIso8601String(),
  'referenceId': ?instance.referenceId,
  'user': instance.user.toJson(),
};

const _$PointTransactionDTOReasonEnumEnumMap = {
  PointTransactionDTOReasonEnum.COMPLAINT_REGISTERED: 'COMPLAINT_REGISTERED',
  PointTransactionDTOReasonEnum.TASK_COMMITTED: 'TASK_COMMITTED',
  PointTransactionDTOReasonEnum.WORK_INVOLVED: 'WORK_INVOLVED',
  PointTransactionDTOReasonEnum.WORK_COMPLETED: 'WORK_COMPLETED',
  PointTransactionDTOReasonEnum.PROPOSAL_CREATED: 'PROPOSAL_CREATED',
  PointTransactionDTOReasonEnum.AUDIT_VERIFIED: 'AUDIT_VERIFIED',
  PointTransactionDTOReasonEnum.CIVIC_VOTE_CAST: 'CIVIC_VOTE_CAST',
};
