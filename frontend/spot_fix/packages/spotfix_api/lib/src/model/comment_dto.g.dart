// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_dto.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CommentDTOCWProxy {
  CommentDTO id(int? id);

  CommentDTO title(String? title);

  CommentDTO content(String? content);

  CommentDTO createdDate(DateTime createdDate);

  CommentDTO updatedDate(DateTime? updatedDate);

  CommentDTO deleted(bool deleted);

  CommentDTO deletedDate(DateTime? deletedDate);

  CommentDTO ticket(TicketDTO? ticket);

  CommentDTO wardProposal(WardProposalDTO? wardProposal);

  CommentDTO user(UserDTO user);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CommentDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CommentDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  CommentDTO call({
    int? id,
    String? title,
    String? content,
    DateTime createdDate,
    DateTime? updatedDate,
    bool deleted,
    DateTime? deletedDate,
    TicketDTO? ticket,
    WardProposalDTO? wardProposal,
    UserDTO user,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfCommentDTO.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfCommentDTO.copyWith.fieldName(...)`
class _$CommentDTOCWProxyImpl implements _$CommentDTOCWProxy {
  const _$CommentDTOCWProxyImpl(this._value);

  final CommentDTO _value;

  @override
  CommentDTO id(int? id) => this(id: id);

  @override
  CommentDTO title(String? title) => this(title: title);

  @override
  CommentDTO content(String? content) => this(content: content);

  @override
  CommentDTO createdDate(DateTime createdDate) =>
      this(createdDate: createdDate);

  @override
  CommentDTO updatedDate(DateTime? updatedDate) =>
      this(updatedDate: updatedDate);

  @override
  CommentDTO deleted(bool deleted) => this(deleted: deleted);

  @override
  CommentDTO deletedDate(DateTime? deletedDate) =>
      this(deletedDate: deletedDate);

  @override
  CommentDTO ticket(TicketDTO? ticket) => this(ticket: ticket);

  @override
  CommentDTO wardProposal(WardProposalDTO? wardProposal) =>
      this(wardProposal: wardProposal);

  @override
  CommentDTO user(UserDTO user) => this(user: user);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CommentDTO(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CommentDTO(...).copyWith(id: 12, name: "My name")
  /// ````
  CommentDTO call({
    Object? id = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? content = const $CopyWithPlaceholder(),
    Object? createdDate = const $CopyWithPlaceholder(),
    Object? updatedDate = const $CopyWithPlaceholder(),
    Object? deleted = const $CopyWithPlaceholder(),
    Object? deletedDate = const $CopyWithPlaceholder(),
    Object? ticket = const $CopyWithPlaceholder(),
    Object? wardProposal = const $CopyWithPlaceholder(),
    Object? user = const $CopyWithPlaceholder(),
  }) {
    return CommentDTO(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int?,
      title: title == const $CopyWithPlaceholder()
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String?,
      content: content == const $CopyWithPlaceholder()
          ? _value.content
          // ignore: cast_nullable_to_non_nullable
          : content as String?,
      createdDate: createdDate == const $CopyWithPlaceholder()
          ? _value.createdDate
          // ignore: cast_nullable_to_non_nullable
          : createdDate as DateTime,
      updatedDate: updatedDate == const $CopyWithPlaceholder()
          ? _value.updatedDate
          // ignore: cast_nullable_to_non_nullable
          : updatedDate as DateTime?,
      deleted: deleted == const $CopyWithPlaceholder()
          ? _value.deleted
          // ignore: cast_nullable_to_non_nullable
          : deleted as bool,
      deletedDate: deletedDate == const $CopyWithPlaceholder()
          ? _value.deletedDate
          // ignore: cast_nullable_to_non_nullable
          : deletedDate as DateTime?,
      ticket: ticket == const $CopyWithPlaceholder()
          ? _value.ticket
          // ignore: cast_nullable_to_non_nullable
          : ticket as TicketDTO?,
      wardProposal: wardProposal == const $CopyWithPlaceholder()
          ? _value.wardProposal
          // ignore: cast_nullable_to_non_nullable
          : wardProposal as WardProposalDTO?,
      user: user == const $CopyWithPlaceholder()
          ? _value.user
          // ignore: cast_nullable_to_non_nullable
          : user as UserDTO,
    );
  }
}

extension $CommentDTOCopyWith on CommentDTO {
  /// Returns a callable class that can be used as follows: `instanceOfCommentDTO.copyWith(...)` or like so:`instanceOfCommentDTO.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CommentDTOCWProxy get copyWith => _$CommentDTOCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommentDTO _$CommentDTOFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CommentDTO', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['createdDate', 'deleted', 'user']);
      final val = CommentDTO(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt()),
        title: $checkedConvert('title', (v) => v as String?),
        content: $checkedConvert('content', (v) => v as String?),
        createdDate: $checkedConvert(
          'createdDate',
          (v) => DateTime.parse(v as String),
        ),
        updatedDate: $checkedConvert(
          'updatedDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        deleted: $checkedConvert('deleted', (v) => v as bool),
        deletedDate: $checkedConvert(
          'deletedDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        ticket: $checkedConvert(
          'ticket',
          (v) =>
              v == null ? null : TicketDTO.fromJson(v as Map<String, dynamic>),
        ),
        wardProposal: $checkedConvert(
          'wardProposal',
          (v) => v == null
              ? null
              : WardProposalDTO.fromJson(v as Map<String, dynamic>),
        ),
        user: $checkedConvert(
          'user',
          (v) => UserDTO.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CommentDTOToJson(CommentDTO instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'title': ?instance.title,
      'content': ?instance.content,
      'createdDate': instance.createdDate.toIso8601String(),
      'updatedDate': ?instance.updatedDate?.toIso8601String(),
      'deleted': instance.deleted,
      'deletedDate': ?instance.deletedDate?.toIso8601String(),
      'ticket': ?instance.ticket?.toJson(),
      'wardProposal': ?instance.wardProposal?.toJson(),
      'user': instance.user.toJson(),
    };
