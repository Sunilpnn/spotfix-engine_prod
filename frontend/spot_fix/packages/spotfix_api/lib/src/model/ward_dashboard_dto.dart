//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ward_dashboard_dto.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WardDashboardDTO {
  /// Returns a new [WardDashboardDTO] instance.
  WardDashboardDTO({

     this.wardId,

     this.wardNumber,

     this.wardName,

     this.totalTickets,

     this.openTickets,

     this.underReviewTickets,

     this.approvedTickets,

     this.assignedTickets,

     this.inProgressTickets,

     this.resolvedTickets,

     this.rejectedTickets,

     this.closedTickets,

     this.resolutionRate,
  });

  @JsonKey(
    
    name: r'wardId',
    required: false,
    includeIfNull: false,
  )


  final int? wardId;



  @JsonKey(
    
    name: r'wardNumber',
    required: false,
    includeIfNull: false,
  )


  final int? wardNumber;



  @JsonKey(
    
    name: r'wardName',
    required: false,
    includeIfNull: false,
  )


  final String? wardName;



  @JsonKey(
    
    name: r'totalTickets',
    required: false,
    includeIfNull: false,
  )


  final int? totalTickets;



  @JsonKey(
    
    name: r'openTickets',
    required: false,
    includeIfNull: false,
  )


  final int? openTickets;



  @JsonKey(
    
    name: r'underReviewTickets',
    required: false,
    includeIfNull: false,
  )


  final int? underReviewTickets;



  @JsonKey(
    
    name: r'approvedTickets',
    required: false,
    includeIfNull: false,
  )


  final int? approvedTickets;



  @JsonKey(
    
    name: r'assignedTickets',
    required: false,
    includeIfNull: false,
  )


  final int? assignedTickets;



  @JsonKey(
    
    name: r'inProgressTickets',
    required: false,
    includeIfNull: false,
  )


  final int? inProgressTickets;



  @JsonKey(
    
    name: r'resolvedTickets',
    required: false,
    includeIfNull: false,
  )


  final int? resolvedTickets;



  @JsonKey(
    
    name: r'rejectedTickets',
    required: false,
    includeIfNull: false,
  )


  final int? rejectedTickets;



  @JsonKey(
    
    name: r'closedTickets',
    required: false,
    includeIfNull: false,
  )


  final int? closedTickets;



  @JsonKey(
    
    name: r'resolutionRate',
    required: false,
    includeIfNull: false,
  )


  final double? resolutionRate;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WardDashboardDTO &&
      other.wardId == wardId &&
      other.wardNumber == wardNumber &&
      other.wardName == wardName &&
      other.totalTickets == totalTickets &&
      other.openTickets == openTickets &&
      other.underReviewTickets == underReviewTickets &&
      other.approvedTickets == approvedTickets &&
      other.assignedTickets == assignedTickets &&
      other.inProgressTickets == inProgressTickets &&
      other.resolvedTickets == resolvedTickets &&
      other.rejectedTickets == rejectedTickets &&
      other.closedTickets == closedTickets &&
      other.resolutionRate == resolutionRate;

    @override
    int get hashCode =>
        wardId.hashCode +
        wardNumber.hashCode +
        wardName.hashCode +
        totalTickets.hashCode +
        openTickets.hashCode +
        underReviewTickets.hashCode +
        approvedTickets.hashCode +
        assignedTickets.hashCode +
        inProgressTickets.hashCode +
        resolvedTickets.hashCode +
        rejectedTickets.hashCode +
        closedTickets.hashCode +
        resolutionRate.hashCode;

  factory WardDashboardDTO.fromJson(Map<String, dynamic> json) => _$WardDashboardDTOFromJson(json);

  Map<String, dynamic> toJson() => _$WardDashboardDTOToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

