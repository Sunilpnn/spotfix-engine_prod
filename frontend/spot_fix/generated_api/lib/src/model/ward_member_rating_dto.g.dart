// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ward_member_rating_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WardMemberRatingDTO extends WardMemberRatingDTO {
  @override
  final int? id;
  @override
  final int ratingScore;
  @override
  final int? responsivenessScore;
  @override
  final int? executionScore;
  @override
  final String? feedback;
  @override
  final DateTime createdDate;
  @override
  final WardTenureDTO wardTenure;
  @override
  final UserDTO citizen;

  factory _$WardMemberRatingDTO(
          [void Function(WardMemberRatingDTOBuilder)? updates]) =>
      (WardMemberRatingDTOBuilder()..update(updates))._build();

  _$WardMemberRatingDTO._(
      {this.id,
      required this.ratingScore,
      this.responsivenessScore,
      this.executionScore,
      this.feedback,
      required this.createdDate,
      required this.wardTenure,
      required this.citizen})
      : super._();
  @override
  WardMemberRatingDTO rebuild(
          void Function(WardMemberRatingDTOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WardMemberRatingDTOBuilder toBuilder() =>
      WardMemberRatingDTOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WardMemberRatingDTO &&
        id == other.id &&
        ratingScore == other.ratingScore &&
        responsivenessScore == other.responsivenessScore &&
        executionScore == other.executionScore &&
        feedback == other.feedback &&
        createdDate == other.createdDate &&
        wardTenure == other.wardTenure &&
        citizen == other.citizen;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, ratingScore.hashCode);
    _$hash = $jc(_$hash, responsivenessScore.hashCode);
    _$hash = $jc(_$hash, executionScore.hashCode);
    _$hash = $jc(_$hash, feedback.hashCode);
    _$hash = $jc(_$hash, createdDate.hashCode);
    _$hash = $jc(_$hash, wardTenure.hashCode);
    _$hash = $jc(_$hash, citizen.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WardMemberRatingDTO')
          ..add('id', id)
          ..add('ratingScore', ratingScore)
          ..add('responsivenessScore', responsivenessScore)
          ..add('executionScore', executionScore)
          ..add('feedback', feedback)
          ..add('createdDate', createdDate)
          ..add('wardTenure', wardTenure)
          ..add('citizen', citizen))
        .toString();
  }
}

class WardMemberRatingDTOBuilder
    implements Builder<WardMemberRatingDTO, WardMemberRatingDTOBuilder> {
  _$WardMemberRatingDTO? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  int? _ratingScore;
  int? get ratingScore => _$this._ratingScore;
  set ratingScore(int? ratingScore) => _$this._ratingScore = ratingScore;

  int? _responsivenessScore;
  int? get responsivenessScore => _$this._responsivenessScore;
  set responsivenessScore(int? responsivenessScore) =>
      _$this._responsivenessScore = responsivenessScore;

  int? _executionScore;
  int? get executionScore => _$this._executionScore;
  set executionScore(int? executionScore) =>
      _$this._executionScore = executionScore;

  String? _feedback;
  String? get feedback => _$this._feedback;
  set feedback(String? feedback) => _$this._feedback = feedback;

  DateTime? _createdDate;
  DateTime? get createdDate => _$this._createdDate;
  set createdDate(DateTime? createdDate) => _$this._createdDate = createdDate;

  WardTenureDTOBuilder? _wardTenure;
  WardTenureDTOBuilder get wardTenure =>
      _$this._wardTenure ??= WardTenureDTOBuilder();
  set wardTenure(WardTenureDTOBuilder? wardTenure) =>
      _$this._wardTenure = wardTenure;

  UserDTOBuilder? _citizen;
  UserDTOBuilder get citizen => _$this._citizen ??= UserDTOBuilder();
  set citizen(UserDTOBuilder? citizen) => _$this._citizen = citizen;

  WardMemberRatingDTOBuilder() {
    WardMemberRatingDTO._defaults(this);
  }

  WardMemberRatingDTOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _ratingScore = $v.ratingScore;
      _responsivenessScore = $v.responsivenessScore;
      _executionScore = $v.executionScore;
      _feedback = $v.feedback;
      _createdDate = $v.createdDate;
      _wardTenure = $v.wardTenure.toBuilder();
      _citizen = $v.citizen.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WardMemberRatingDTO other) {
    _$v = other as _$WardMemberRatingDTO;
  }

  @override
  void update(void Function(WardMemberRatingDTOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WardMemberRatingDTO build() => _build();

  _$WardMemberRatingDTO _build() {
    _$WardMemberRatingDTO _$result;
    try {
      _$result = _$v ??
          _$WardMemberRatingDTO._(
            id: id,
            ratingScore: BuiltValueNullFieldError.checkNotNull(
                ratingScore, r'WardMemberRatingDTO', 'ratingScore'),
            responsivenessScore: responsivenessScore,
            executionScore: executionScore,
            feedback: feedback,
            createdDate: BuiltValueNullFieldError.checkNotNull(
                createdDate, r'WardMemberRatingDTO', 'createdDate'),
            wardTenure: wardTenure.build(),
            citizen: citizen.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'wardTenure';
        wardTenure.build();
        _$failedField = 'citizen';
        citizen.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WardMemberRatingDTO', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
