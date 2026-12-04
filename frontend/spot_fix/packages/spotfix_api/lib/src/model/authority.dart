//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'authority.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Authority {
  /// Returns a new [Authority] instance.
  Authority({

    required  this.name,
  });

  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Authority &&
      other.name == name;

    @override
    int get hashCode =>
        name.hashCode;

  factory Authority.fromJson(Map<String, dynamic> json) => _$AuthorityFromJson(json);

  Map<String, dynamic> toJson() => _$AuthorityToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

