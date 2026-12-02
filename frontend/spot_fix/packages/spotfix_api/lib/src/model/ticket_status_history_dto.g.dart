// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_status_history_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TicketStatusHistoryDTOCWProxy {
  TicketStatusHistoryDTO id(int? id);

  TicketStatusHistoryDTO oldStatus(
    TicketStatusHistoryDTOOldStatusEnum oldStatus,
  );

  TicketStatusHistoryDTO newStatus(
    TicketStatusHistoryDTONewStatusEnum newStatus,
  );

  TicketStatusHistoryDTO changedDate(DateTime changedDate);

  TicketStatusHistoryDTO ticket(TicketDTO ticket);

  TicketStatusHistoryDTO changedBy(UserDTO changedBy);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TicketStatusHistoryDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TicketStatusHistoryDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  TicketStatusHistoryDTO call({
    int? id,
    TicketStatusHistoryDTOOldStatusEnum oldStatus,
    TicketStatusHistoryDTONewStatusEnum newStatus,
    DateTime changedDate,
    TicketDTO ticket,
    UserDTO changedBy,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfTicketStatusHistoryDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfTicketStatusHistoryDTO.copyWith.fieldName(...)`
class _$TicketStatusHistoryDTOCWProxyImpl
    implements _$TicketStatusHistoryDTOCWProxy {
  const _$TicketStatusHistoryDTOCWProxyImpl(this._value);

  final TicketStatusHistoryDTO _value;

  @override
  TicketStatusHistoryDTO id(int? id) => this(id: id);

  @override
  TicketStatusHistoryDTO oldStatus(
    TicketStatusHistoryDTOOldStatusEnum oldStatus,
  ) => this(oldStatus: oldStatus);

  @override
  TicketStatusHistoryDTO newStatus(
    TicketStatusHistoryDTONewStatusEnum newStatus,
  ) => this(newStatus: newStatus);

  @override
  TicketStatusHistoryDTO changedDate(DateTime changedDate) =>
      this(changedDate: changedDate);

  @override
  TicketStatusHistoryDTO ticket(TicketDTO ticket) => this(ticket: ticket);

  @override
  TicketStatusHistoryDTO changedBy(UserDTO changedBy) =>
      this(changedBy: changedBy);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TicketStatusHistoryDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TicketStatusHistoryDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  TicketStatusHistoryDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? oldStatus = const $CopyWithPlaceholder(),
    Object? newStatus = const $CopyWithPlaceholder(),
    Object? changedDate = const $CopyWithPlaceholder(),
    Object? ticket = const $CopyWithPlaceholder(),
    Object? changedBy = const $CopyWithPlaceholder(),
  }) {
    return TicketStatusHistoryDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      oldStatus: oldStatus == const $CopyWithPlaceholder()
          ? _value.oldStatus
          // ignore: cast_nullable_to_non_nullable
          : oldStatus as TicketStatusHistoryDTOOldStatusEnum,
      newStatus: newStatus == const $CopyWithPlaceholder()
          ? _value.newStatus
          // ignore: cast_nullable_to_non_nullable
          : newStatus as TicketStatusHistoryDTONewStatusEnum,
      changedDate: changedDate == const $CopyWithPlaceholder()
          ? _value.changedDate
          // ignore: cast_nullable_to_non_nullable
          : changedDate as DateTime,
      ticket: ticket == const $CopyWithPlaceholder()
          ? _value.ticket
          // ignore: cast_nullable_to_non_nullable
          : ticket as TicketDTO,
      changedBy: changedBy == const $CopyWithPlaceholder()
          ? _value.changedBy
          // ignore: cast_nullable_to_non_nullable
          : changedBy as UserDTO,
    );
  }
}

extension $TicketStatusHistoryDTOCopyWith on TicketStatusHistoryDTO {
  /// Returns a callable class that can be used as follows: `instanceOfTicketStatusHistoryDTO.copyWith(...)` or like so:`instanceOfTicketStatusHistoryDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TicketStatusHistoryDTOCWProxy get copyWith =>
      _$TicketStatusHistoryDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketStatusHistoryDTO _$TicketStatusHistoryDTOFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('TicketStatusHistoryDTO', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'oldStatus',
      'newStatus',
      'changedDate',
      'ticket',
      'changedBy',
    ],
  );
  final val = TicketStatusHistoryDTO(
    id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
    oldStatus: $checkedConvert(
      'oldStatus',
      (v) => $enumDecode(_$TicketStatusHistoryDTOOldStatusEnumEnumMap, v),
    ),
    newStatus: $checkedConvert(
      'newStatus',
      (v) => $enumDecode(_$TicketStatusHistoryDTONewStatusEnumEnumMap, v),
    ),
    changedDate: $checkedConvert(
      'changedDate',
      (v) => DateTime.parse(v as String),
    ),
    ticket: $checkedConvert(
      'ticket',
      (v) => TicketDTO.fromJson(v as Map<String, dynamic>),
    ),
    changedBy: $checkedConvert(
      'changedBy',
      (v) => UserDTO.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$TicketStatusHistoryDTOToJson(
  TicketStatusHistoryDTO instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'oldStatus':
      _$TicketStatusHistoryDTOOldStatusEnumEnumMap[instance.oldStatus]!,
  'newStatus':
      _$TicketStatusHistoryDTONewStatusEnumEnumMap[instance.newStatus]!,
  'changedDate': instance.changedDate.toIso8601String(),
  'ticket': instance.ticket.toJson(),
  'changedBy': instance.changedBy.toJson(),
};

const _$TicketStatusHistoryDTOOldStatusEnumEnumMap = {
  TicketStatusHistoryDTOOldStatusEnum.OPEN: 'OPEN',
  TicketStatusHistoryDTOOldStatusEnum.UNDER_REVIEW: 'UNDER_REVIEW',
  TicketStatusHistoryDTOOldStatusEnum.APPROVED: 'APPROVED',
  TicketStatusHistoryDTOOldStatusEnum.ASSIGNED: 'ASSIGNED',
  TicketStatusHistoryDTOOldStatusEnum.IN_PROGRESS: 'IN_PROGRESS',
  TicketStatusHistoryDTOOldStatusEnum.RESOLVED: 'RESOLVED',
  TicketStatusHistoryDTOOldStatusEnum.REJECTED: 'REJECTED',
  TicketStatusHistoryDTOOldStatusEnum.CLOSED: 'CLOSED',
};

const _$TicketStatusHistoryDTONewStatusEnumEnumMap = {
  TicketStatusHistoryDTONewStatusEnum.OPEN: 'OPEN',
  TicketStatusHistoryDTONewStatusEnum.UNDER_REVIEW: 'UNDER_REVIEW',
  TicketStatusHistoryDTONewStatusEnum.APPROVED: 'APPROVED',
  TicketStatusHistoryDTONewStatusEnum.ASSIGNED: 'ASSIGNED',
  TicketStatusHistoryDTONewStatusEnum.IN_PROGRESS: 'IN_PROGRESS',
  TicketStatusHistoryDTONewStatusEnum.RESOLVED: 'RESOLVED',
  TicketStatusHistoryDTONewStatusEnum.REJECTED: 'REJECTED',
  TicketStatusHistoryDTONewStatusEnum.CLOSED: 'CLOSED',
};
