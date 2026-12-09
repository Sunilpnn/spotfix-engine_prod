//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:openapi/src/date_serializer.dart';
import 'package:openapi/src/model/date.dart';

import 'package:openapi/src/model/admin_user_dto.dart';
import 'package:openapi/src/model/attachment_dto.dart';
import 'package:openapi/src/model/authority.dart';
import 'package:openapi/src/model/budget_ledger_dto.dart';
import 'package:openapi/src/model/comment_dto.dart';
import 'package:openapi/src/model/department_dto.dart';
import 'package:openapi/src/model/google_login_vm.dart';
import 'package:openapi/src/model/grama_panchayat_dto.dart';
import 'package:openapi/src/model/jwt_token.dart';
import 'package:openapi/src/model/key_and_password_vm.dart';
import 'package:openapi/src/model/location_dto.dart';
import 'package:openapi/src/model/login_vm.dart';
import 'package:openapi/src/model/managed_user_vm.dart';
import 'package:openapi/src/model/milestone_audit_dto.dart';
import 'package:openapi/src/model/password_change_dto.dart';
import 'package:openapi/src/model/point_transaction_dto.dart';
import 'package:openapi/src/model/proxy_delegation_dto.dart';
import 'package:openapi/src/model/refresh_token_vm.dart';
import 'package:openapi/src/model/ticket_dto.dart';
import 'package:openapi/src/model/ticket_status_history_dto.dart';
import 'package:openapi/src/model/ticket_vote_dto.dart';
import 'package:openapi/src/model/user.dart';
import 'package:openapi/src/model/user_dto.dart';
import 'package:openapi/src/model/user_profile_dto.dart';
import 'package:openapi/src/model/ward_budget_allocation_dto.dart';
import 'package:openapi/src/model/ward_dto.dart';
import 'package:openapi/src/model/ward_dashboard_dto.dart';
import 'package:openapi/src/model/ward_member_rating_dto.dart';
import 'package:openapi/src/model/ward_proposal_dto.dart';
import 'package:openapi/src/model/ward_proposal_vote_dto.dart';
import 'package:openapi/src/model/ward_tenure_dto.dart';
import 'package:openapi/src/model/work_assignment_dto.dart';
import 'package:openapi/src/model/work_plan_dto.dart';

part 'serializers.g.dart';

@SerializersFor([
  AdminUserDTO,
  AttachmentDTO,
  Authority,
  BudgetLedgerDTO,
  CommentDTO,
  DepartmentDTO,
  GoogleLoginVM,
  GramaPanchayatDTO,
  JWTToken,
  KeyAndPasswordVM,
  LocationDTO,
  LoginVM,
  ManagedUserVM,
  MilestoneAuditDTO,
  PasswordChangeDTO,
  PointTransactionDTO,
  ProxyDelegationDTO,
  RefreshTokenVM,
  TicketDTO,
  TicketStatusHistoryDTO,
  TicketVoteDTO,
  User,
  UserDTO,
  UserProfileDTO,
  WardBudgetAllocationDTO,
  WardDTO,
  WardDashboardDTO,
  WardMemberRatingDTO,
  WardProposalDTO,
  WardProposalVoteDTO,
  WardTenureDTO,
  WorkAssignmentDTO,
  WorkPlanDTO,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(GramaPanchayatDTO)]),
        () => ListBuilder<GramaPanchayatDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WorkAssignmentDTO)]),
        () => ListBuilder<WorkAssignmentDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AdminUserDTO)]),
        () => ListBuilder<AdminUserDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WardDashboardDTO)]),
        () => ListBuilder<WardDashboardDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WardDTO)]),
        () => ListBuilder<WardDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(PointTransactionDTO)]),
        () => ListBuilder<PointTransactionDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DepartmentDTO)]),
        () => ListBuilder<DepartmentDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WardBudgetAllocationDTO)]),
        () => ListBuilder<WardBudgetAllocationDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(BudgetLedgerDTO)]),
        () => ListBuilder<BudgetLedgerDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(MilestoneAuditDTO)]),
        () => ListBuilder<MilestoneAuditDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(UserProfileDTO)]),
        () => ListBuilder<UserProfileDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WardMemberRatingDTO)]),
        () => ListBuilder<WardMemberRatingDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TicketDTO)]),
        () => ListBuilder<TicketDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(double)]),
        () => ListBuilder<double>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Authority)]),
        () => ListBuilder<Authority>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(CommentDTO)]),
        () => ListBuilder<CommentDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WardProposalDTO)]),
        () => ListBuilder<WardProposalDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(num)]),
        () => ListBuilder<num>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WardTenureDTO)]),
        () => ListBuilder<WardTenureDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltSet, [FullType(String)]),
        () => SetBuilder<String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DateTime)]),
        () => ListBuilder<DateTime>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(bool)]),
        () => ListBuilder<bool>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ProxyDelegationDTO)]),
        () => ListBuilder<ProxyDelegationDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WardProposalVoteDTO)]),
        () => ListBuilder<WardProposalVoteDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(LocationDTO)]),
        () => ListBuilder<LocationDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(WorkPlanDTO)]),
        () => ListBuilder<WorkPlanDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TicketStatusHistoryDTO)]),
        () => ListBuilder<TicketStatusHistoryDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TicketVoteDTO)]),
        () => ListBuilder<TicketVoteDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(int)]),
        () => ListBuilder<int>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(String)]),
        () => ListBuilder<String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(UserDTO)]),
        () => ListBuilder<UserDTO>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AttachmentDTO)]),
        () => ListBuilder<AttachmentDTO>(),
      )
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer())
    ).build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
