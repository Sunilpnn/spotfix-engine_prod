import 'package:spotfix_api/src/model/admin_user_dto.dart';
import 'package:spotfix_api/src/model/attachment_dto.dart';
import 'package:spotfix_api/src/model/authority.dart';
import 'package:spotfix_api/src/model/budget_ledger_dto.dart';
import 'package:spotfix_api/src/model/comment_dto.dart';
import 'package:spotfix_api/src/model/department_dto.dart';
import 'package:spotfix_api/src/model/google_login_vm.dart';
import 'package:spotfix_api/src/model/grama_panchayat_dto.dart';
import 'package:spotfix_api/src/model/jwt_token.dart';
import 'package:spotfix_api/src/model/key_and_password_vm.dart';
import 'package:spotfix_api/src/model/location_dto.dart';
import 'package:spotfix_api/src/model/login_vm.dart';
import 'package:spotfix_api/src/model/managed_user_vm.dart';
import 'package:spotfix_api/src/model/milestone_audit_dto.dart';
import 'package:spotfix_api/src/model/password_change_dto.dart';
import 'package:spotfix_api/src/model/point_transaction_dto.dart';
import 'package:spotfix_api/src/model/proxy_delegation_dto.dart';
import 'package:spotfix_api/src/model/ticket_dto.dart';
import 'package:spotfix_api/src/model/ticket_status_history_dto.dart';
import 'package:spotfix_api/src/model/ticket_vote_dto.dart';
import 'package:spotfix_api/src/model/user.dart';
import 'package:spotfix_api/src/model/user_dto.dart';
import 'package:spotfix_api/src/model/user_profile_dto.dart';
import 'package:spotfix_api/src/model/ward_budget_allocation_dto.dart';
import 'package:spotfix_api/src/model/ward_dto.dart';
import 'package:spotfix_api/src/model/ward_dashboard_dto.dart';
import 'package:spotfix_api/src/model/ward_member_rating_dto.dart';
import 'package:spotfix_api/src/model/ward_proposal_dto.dart';
import 'package:spotfix_api/src/model/ward_proposal_vote_dto.dart';
import 'package:spotfix_api/src/model/ward_tenure_dto.dart';
import 'package:spotfix_api/src/model/work_assignment_dto.dart';
import 'package:spotfix_api/src/model/work_plan_dto.dart';

final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

  ReturnType deserialize<ReturnType, BaseType>(dynamic value, String targetType, {bool growable= true}) {
      switch (targetType) {
        case 'String':
          return '$value' as ReturnType;
        case 'int':
          return (value is int ? value : int.parse('$value')) as ReturnType;
        case 'bool':
          if (value is bool) {
            return value as ReturnType;
          }
          final valueString = '$value'.toLowerCase();
          return (valueString == 'true' || valueString == '1') as ReturnType;
        case 'double':
          return (value is double ? value : double.parse('$value')) as ReturnType;
        case 'AdminUserDTO':
          return AdminUserDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AttachmentDTO':
          return AttachmentDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Authority':
          return Authority.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BudgetLedgerDTO':
          return BudgetLedgerDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CommentDTO':
          return CommentDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DepartmentDTO':
          return DepartmentDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'GoogleLoginVM':
          return GoogleLoginVM.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'GramaPanchayatDTO':
          return GramaPanchayatDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'JWTToken':
          return JWTToken.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'KeyAndPasswordVM':
          return KeyAndPasswordVM.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LocationDTO':
          return LocationDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LoginVM':
          return LoginVM.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ManagedUserVM':
          return ManagedUserVM.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MilestoneAuditDTO':
          return MilestoneAuditDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PasswordChangeDTO':
          return PasswordChangeDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PointTransactionDTO':
          return PointTransactionDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ProxyDelegationDTO':
          return ProxyDelegationDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'TicketDTO':
          return TicketDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'TicketStatusHistoryDTO':
          return TicketStatusHistoryDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'TicketVoteDTO':
          return TicketVoteDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'User':
          return User.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UserDTO':
          return UserDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'UserProfileDTO':
          return UserProfileDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'WardBudgetAllocationDTO':
          return WardBudgetAllocationDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'WardDTO':
          return WardDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'WardDashboardDTO':
          return WardDashboardDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'WardMemberRatingDTO':
          return WardMemberRatingDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'WardProposalDTO':
          return WardProposalDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'WardProposalVoteDTO':
          return WardProposalVoteDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'WardTenureDTO':
          return WardTenureDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'WorkAssignmentDTO':
          return WorkAssignmentDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'WorkPlanDTO':
          return WorkPlanDTO.fromJson(value as Map<String, dynamic>) as ReturnType;
        default:
          RegExpMatch? match;

          if (value is List && (match = _regList.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toList(growable: growable) as ReturnType;
          }
          if (value is Set && (match = _regSet.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toSet() as ReturnType;
          }
          if (value is Map && (match = _regMap.firstMatch(targetType)) != null) {
            targetType = match![1]!.trim(); // ignore: parameter_assignments
            return Map<String, BaseType>.fromIterables(
              value.keys as Iterable<String>,
              value.values.map((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable)),
            ) as ReturnType;
          }
          break;
    }
    throw Exception('Cannot deserialize');
  }