//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:dio/dio.dart';
import 'package:spotfix_api/src/auth/api_key_auth.dart';
import 'package:spotfix_api/src/auth/basic_auth.dart';
import 'package:spotfix_api/src/auth/bearer_auth.dart';
import 'package:spotfix_api/src/auth/oauth.dart';
import 'package:spotfix_api/src/api/account_resource_api.dart';
import 'package:spotfix_api/src/api/attachment_resource_api.dart';
import 'package:spotfix_api/src/api/authenticate_controller_api.dart';
import 'package:spotfix_api/src/api/authority_resource_api.dart';
import 'package:spotfix_api/src/api/budget_ledger_resource_api.dart';
import 'package:spotfix_api/src/api/comment_resource_api.dart';
import 'package:spotfix_api/src/api/department_resource_api.dart';
import 'package:spotfix_api/src/api/grama_panchayat_resource_api.dart';
import 'package:spotfix_api/src/api/location_resource_api.dart';
import 'package:spotfix_api/src/api/milestone_audit_resource_api.dart';
import 'package:spotfix_api/src/api/point_transaction_resource_api.dart';
import 'package:spotfix_api/src/api/proxy_delegation_resource_api.dart';
import 'package:spotfix_api/src/api/public_user_resource_api.dart';
import 'package:spotfix_api/src/api/ticket_resource_api.dart';
import 'package:spotfix_api/src/api/ticket_status_history_resource_api.dart';
import 'package:spotfix_api/src/api/ticket_vote_resource_api.dart';
import 'package:spotfix_api/src/api/user_profile_resource_api.dart';
import 'package:spotfix_api/src/api/user_resource_api.dart';
import 'package:spotfix_api/src/api/ward_budget_allocation_resource_api.dart';
import 'package:spotfix_api/src/api/ward_dashboard_resource_api.dart';
import 'package:spotfix_api/src/api/ward_member_rating_resource_api.dart';
import 'package:spotfix_api/src/api/ward_proposal_resource_api.dart';
import 'package:spotfix_api/src/api/ward_proposal_vote_resource_api.dart';
import 'package:spotfix_api/src/api/ward_resource_api.dart';
import 'package:spotfix_api/src/api/ward_tenure_resource_api.dart';
import 'package:spotfix_api/src/api/work_assignment_resource_api.dart';
import 'package:spotfix_api/src/api/work_plan_resource_api.dart';

class SpotfixApi {
  static const String basePath = r'http://localhost:8081';

  final Dio dio;
  SpotfixApi({
    Dio? dio,
    String? basePathOverride,
    List<Interceptor>? interceptors,
  })  : 
        this.dio = dio ??
            Dio(BaseOptions(
              baseUrl: basePathOverride ?? basePath,
              connectTimeout: const Duration(milliseconds: 5000),
              receiveTimeout: const Duration(milliseconds: 3000),
            )) {
    if (interceptors == null) {
      this.dio.interceptors.addAll([
        OAuthInterceptor(),
        BasicAuthInterceptor(),
        BearerAuthInterceptor(),
        ApiKeyAuthInterceptor(),
      ]);
    } else {
      this.dio.interceptors.addAll(interceptors);
    }
  }

  void setOAuthToken(String name, String token) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor) as OAuthInterceptor).tokens[name] = token;
    }
  }

  void setBearerAuth(String name, String token) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens[name] = token;
    }
  }

  void setBasicAuth(String name, String username, String password) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor) as BasicAuthInterceptor).authInfo[name] = BasicAuthInfo(username, password);
    }
  }

  void setApiKey(String name, String apiKey) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((element) => element is ApiKeyAuthInterceptor) as ApiKeyAuthInterceptor).apiKeys[name] = apiKey;
    }
  }

  /// Get AccountResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AccountResourceApi getAccountResourceApi() {
    return AccountResourceApi(dio);
  }

  /// Get AttachmentResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AttachmentResourceApi getAttachmentResourceApi() {
    return AttachmentResourceApi(dio);
  }

  /// Get AuthenticateControllerApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AuthenticateControllerApi getAuthenticateControllerApi() {
    return AuthenticateControllerApi(dio);
  }

  /// Get AuthorityResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AuthorityResourceApi getAuthorityResourceApi() {
    return AuthorityResourceApi(dio);
  }

  /// Get BudgetLedgerResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  BudgetLedgerResourceApi getBudgetLedgerResourceApi() {
    return BudgetLedgerResourceApi(dio);
  }

  /// Get CommentResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  CommentResourceApi getCommentResourceApi() {
    return CommentResourceApi(dio);
  }

  /// Get DepartmentResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  DepartmentResourceApi getDepartmentResourceApi() {
    return DepartmentResourceApi(dio);
  }

  /// Get GramaPanchayatResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  GramaPanchayatResourceApi getGramaPanchayatResourceApi() {
    return GramaPanchayatResourceApi(dio);
  }

  /// Get LocationResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  LocationResourceApi getLocationResourceApi() {
    return LocationResourceApi(dio);
  }

  /// Get MilestoneAuditResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MilestoneAuditResourceApi getMilestoneAuditResourceApi() {
    return MilestoneAuditResourceApi(dio);
  }

  /// Get PointTransactionResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PointTransactionResourceApi getPointTransactionResourceApi() {
    return PointTransactionResourceApi(dio);
  }

  /// Get ProxyDelegationResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ProxyDelegationResourceApi getProxyDelegationResourceApi() {
    return ProxyDelegationResourceApi(dio);
  }

  /// Get PublicUserResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PublicUserResourceApi getPublicUserResourceApi() {
    return PublicUserResourceApi(dio);
  }

  /// Get TicketResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  TicketResourceApi getTicketResourceApi() {
    return TicketResourceApi(dio);
  }

  /// Get TicketStatusHistoryResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  TicketStatusHistoryResourceApi getTicketStatusHistoryResourceApi() {
    return TicketStatusHistoryResourceApi(dio);
  }

  /// Get TicketVoteResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  TicketVoteResourceApi getTicketVoteResourceApi() {
    return TicketVoteResourceApi(dio);
  }

  /// Get UserProfileResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  UserProfileResourceApi getUserProfileResourceApi() {
    return UserProfileResourceApi(dio);
  }

  /// Get UserResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  UserResourceApi getUserResourceApi() {
    return UserResourceApi(dio);
  }

  /// Get WardBudgetAllocationResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardBudgetAllocationResourceApi getWardBudgetAllocationResourceApi() {
    return WardBudgetAllocationResourceApi(dio);
  }

  /// Get WardDashboardResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardDashboardResourceApi getWardDashboardResourceApi() {
    return WardDashboardResourceApi(dio);
  }

  /// Get WardMemberRatingResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardMemberRatingResourceApi getWardMemberRatingResourceApi() {
    return WardMemberRatingResourceApi(dio);
  }

  /// Get WardProposalResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardProposalResourceApi getWardProposalResourceApi() {
    return WardProposalResourceApi(dio);
  }

  /// Get WardProposalVoteResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardProposalVoteResourceApi getWardProposalVoteResourceApi() {
    return WardProposalVoteResourceApi(dio);
  }

  /// Get WardResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardResourceApi getWardResourceApi() {
    return WardResourceApi(dio);
  }

  /// Get WardTenureResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardTenureResourceApi getWardTenureResourceApi() {
    return WardTenureResourceApi(dio);
  }

  /// Get WorkAssignmentResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WorkAssignmentResourceApi getWorkAssignmentResourceApi() {
    return WorkAssignmentResourceApi(dio);
  }

  /// Get WorkPlanResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WorkPlanResourceApi getWorkPlanResourceApi() {
    return WorkPlanResourceApi(dio);
  }
}
