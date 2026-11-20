// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CommentDTO extends CommentDTO {
  @override
  final int? id;
  @override
  final String? title;
  @override
  final String? content;
  @override
  final DateTime createdDate;
  @override
  final DateTime? updatedDate;
  @override
  final bool deleted;
  @override
  final DateTime? deletedDate;
  @override
  final TicketDTO? ticket;
  @override
  final WardProposalDTO? wardProposal;
  @override
  final UserDTO user;

  factory _$CommentDTO([void Function(CommentDTOBuilder)? updates]) =>
      (CommentDTOBuilder()..update(updates))._build();

  _$CommentDTO._(
      {this.id,
      this.title,
      this.content,
      required this.createdDate,
      this.updatedDate,
      required this.deleted,
      this.deletedDate,
      this.ticket,
      this.wardProposal,
      required this.user})
      : super._();
  @override
  CommentDTO rebuild(void Function(CommentDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CommentDTOBuilder toBuilder() => CommentDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CommentDTO &&
        id == other.id &&
        title == other.title &&
        content == other.content &&
        createdDate == other.createdDate &&
        updatedDate == other.updatedDate &&
        deleted == other.deleted &&
        deletedDate == other.deletedDate &&
        ticket == other.ticket &&
        wardProposal == other.wardProposal &&
        user == other.user;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, content.hashCode);
    _$hash = $jc(_$hash, createdDate.hashCode);
    _$hash = $jc(_$hash, updatedDate.hashCode);
    _$hash = $jc(_$hash, deleted.hashCode);
    _$hash = $jc(_$hash, deletedDate.hashCode);
    _$hash = $jc(_$hash, ticket.hashCode);
    _$hash = $jc(_$hash, wardProposal.hashCode);
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CommentDTO')
          ..add('id', id)
          ..add('title', title)
          ..add('content', content)
          ..add('createdDate', createdDate)
          ..add('updatedDate', updatedDate)
          ..add('deleted', deleted)
          ..add('deletedDate', deletedDate)
          ..add('ticket', ticket)
          ..add('wardProposal', wardProposal)
          ..add('user', user))
        .toString();
  }
}

class CommentDTOBuilder implements Builder<CommentDTO, CommentDTOBuilder> {
  _$CommentDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _content;
  String? get content => _$this._content;
  set content(String? content) => _$this._content = content;

  DateTime? _createdDate;
  DateTime? get createdDate => _$this._createdDate;
  set createdDate(DateTime? createdDate) => _$this._createdDate = createdDate;

  DateTime? _updatedDate;
  DateTime? get updatedDate => _$this._updatedDate;
  set updatedDate(DateTime? updatedDate) => _$this._updatedDate = updatedDate;

  bool? _deleted;
  bool? get deleted => _$this._deleted;
  set deleted(bool? deleted) => _$this._deleted = deleted;

  DateTime? _deletedDate;
  DateTime? get deletedDate => _$this._deletedDate;
  set deletedDate(DateTime? deletedDate) => _$this._deletedDate = deletedDate;

  TicketDTOBuilder? _ticket;
  TicketDTOBuilder get ticket => _$this._ticket ??= TicketDTOBuilder();
  set ticket(TicketDTOBuilder? ticket) => _$this._ticket = ticket;

  WardProposalDTOBuilder? _wardProposal;
  WardProposalDTOBuilder get wardProposal =>
      _$this._wardProposal ??= WardProposalDTOBuilder();
  set wardProposal(WardProposalDTOBuilder? wardProposal) =>
      _$this._wardProposal = wardProposal;

  UserDTOBuilder? _user;
  UserDTOBuilder get user => _$this._user ??= UserDTOBuilder();
  set user(UserDTOBuilder? user) => _$this._user = user;

  CommentDTOBuilder() {
    CommentDTO._defaults(this);
  }

  CommentDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _title = $v.title;
      _content = $v.content;
      _createdDate = $v.createdDate;
      _updatedDate = $v.updatedDate;
      _deleted = $v.deleted;
      _deletedDate = $v.deletedDate;
      _ticket = $v.ticket?.toBuilder();
      _wardProposal = $v.wardProposal?.toBuilder();
      _user = $v.user.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CommentDTO other) {
    _$v = other as _$CommentDTO;
  }

  @override
  void update(void Function(CommentDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CommentDTO build() => _build();

  _$CommentDTO _build() {
    _$CommentDTO _$result;
    try {
      _$result = _$v ??
          _$CommentDTO._(
            id: id,
            title: title,
            content: content,
            createdDate: BuiltValueNullFieldError.checkNotNull(
                createdDate, r'CommentDTO', 'createdDate'),
            updatedDate: updatedDate,
            deleted: BuiltValueNullFieldError.checkNotNull(
                deleted, r'CommentDTO', 'deleted'),
            deletedDate: deletedDate,
            ticket: _ticket?.build(),
            wardProposal: _wardProposal?.build(),
            user: user.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'ticket';
        _ticket?.build();
        _$failedField = 'wardProposal';
        _wardProposal?.build();
        _$failedField = 'user';
        user.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CommentDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
