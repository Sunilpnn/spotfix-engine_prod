// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_vote_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TicketVoteDTOCWProxy {
  TicketVoteDTO id(int? id);

  TicketVoteDTO voteType(TicketVoteDTOVoteTypeEnum voteType);

  TicketVoteDTO createdDate(DateTime createdDate);

  TicketVoteDTO ticket(TicketDTO ticket);

  TicketVoteDTO user(UserDTO user);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TicketVoteDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TicketVoteDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  TicketVoteDTO call({
    int? id,
    TicketVoteDTOVoteTypeEnum voteType,
    DateTime createdDate,
    TicketDTO ticket,
    UserDTO user,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfTicketVoteDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfTicketVoteDTO.copyWith.fieldName(...)`
class _$TicketVoteDTOCWProxyImpl implements _$TicketVoteDTOCWProxy {
  const _$TicketVoteDTOCWProxyImpl(this._value);

  final TicketVoteDTO _value;

  @override
  TicketVoteDTO id(int? id) => this(id: id);

  @override
  TicketVoteDTO voteType(TicketVoteDTOVoteTypeEnum voteType) =>
      this(voteType: voteType);

  @override
  TicketVoteDTO createdDate(DateTime createdDate) =>
      this(createdDate: createdDate);

  @override
  TicketVoteDTO ticket(TicketDTO ticket) => this(ticket: ticket);

  @override
  TicketVoteDTO user(UserDTO user) => this(user: user);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TicketVoteDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TicketVoteDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  TicketVoteDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? voteType = const $CopyWithPlaceholder(),
    Object? createdDate = const $CopyWithPlaceholder(),
    Object? ticket = const $CopyWithPlaceholder(),
    Object? user = const $CopyWithPlaceholder(),
  }) {
    return TicketVoteDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      voteType: voteType == const $CopyWithPlaceholder()
          ? _value.voteType
          // ignore: cast_nullable_to_non_nullable
          : voteType as TicketVoteDTOVoteTypeEnum,
      createdDate: createdDate == const $CopyWithPlaceholder()
          ? _value.createdDate
          // ignore: cast_nullable_to_non_nullable
          : createdDate as DateTime,
      ticket: ticket == const $CopyWithPlaceholder()
          ? _value.ticket
          // ignore: cast_nullable_to_non_nullable
          : ticket as TicketDTO,
      user: user == const $CopyWithPlaceholder()
          ? _value.user
          // ignore: cast_nullable_to_non_nullable
          : user as UserDTO,
    );
  }
}

extension $TicketVoteDTOCopyWith on TicketVoteDTO {
  /// Returns a callable class that can be used as follows: `instanceOfTicketVoteDTO.copyWith(...)` or like so:`instanceOfTicketVoteDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TicketVoteDTOCWProxy get copyWith => _$TicketVoteDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketVoteDTO _$TicketVoteDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TicketVoteDTO', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['voteType', 'createdDate', 'ticket', 'user'],
      );
      final val = TicketVoteDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        voteType: $checkedConvert(
          'voteType',
          (v) => $enumDecode(_$TicketVoteDTOVoteTypeEnumEnumMap, v),
        ),
        createdDate: $checkedConvert(
          'createdDate',
          (v) => DateTime.parse(v as String),
        ),
        ticket: $checkedConvert(
          'ticket',
          (v) => TicketDTO.fromJson(v as Map<String, dynamic>),
        ),
        user: $checkedConvert(
          'user',
          (v) => UserDTO.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$TicketVoteDTOToJson(TicketVoteDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'voteType': _$TicketVoteDTOVoteTypeEnumEnumMap[instance.voteType]!,
      'createdDate': instance.createdDate.toIso8601String(),
      'ticket': instance.ticket.toJson(),
      'user': instance.user.toJson(),
    };

const _$TicketVoteDTOVoteTypeEnumEnumMap = {
  TicketVoteDTOVoteTypeEnum.UPVOTE: 'UPVOTE',
  TicketVoteDTOVoteTypeEnum.DOWNVOTE: 'DOWNVOTE',
};
