//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:dio/dio.dart';
import 'package:built_value/serializer.dart';
import 'package:openapi/src/serializers.dart';
import 'package:openapi/src/auth/api_key_auth.dart';
import 'package:openapi/src/auth/basic_auth.dart';
import 'package:openapi/src/auth/bearer_auth.dart';
import 'package:openapi/src/auth/oauth.dart';
import 'package:openapi/src/api/account_resource_api.dart';
import 'package:openapi/src/api/attachment_resource_api.dart';
import 'package:openapi/src/api/authenticate_controller_api.dart';
import 'package:openapi/src/api/authority_resource_api.dart';
import 'package:openapi/src/api/budget_ledger_resource_api.dart';
import 'package:openapi/src/api/comment_resource_api.dart';
import 'package:openapi/src/api/department_resource_api.dart';
import 'package:openapi/src/api/grama_panchayat_resource_api.dart';
import 'package:openapi/src/api/location_resource_api.dart';
import 'package:openapi/src/api/milestone_audit_resource_api.dart';
import 'package:openapi/src/api/point_transaction_resource_api.dart';
import 'package:openapi/src/api/proxy_delegation_resource_api.dart';
import 'package:openapi/src/api/public_user_resource_api.dart';
import 'package:openapi/src/api/ticket_resource_api.dart';
import 'package:openapi/src/api/ticket_status_history_resource_api.dart';
import 'package:openapi/src/api/ticket_vote_resource_api.dart';
import 'package:openapi/src/api/user_profile_resource_api.dart';
import 'package:openapi/src/api/user_resource_api.dart';
import 'package:openapi/src/api/ward_budget_allocation_resource_api.dart';
import 'package:openapi/src/api/ward_dashboard_resource_api.dart';
import 'package:openapi/src/api/ward_member_rating_resource_api.dart';
import 'package:openapi/src/api/ward_proposal_resource_api.dart';
import 'package:openapi/src/api/ward_proposal_vote_resource_api.dart';
import 'package:openapi/src/api/ward_resource_api.dart';
import 'package:openapi/src/api/ward_tenure_resource_api.dart';
import 'package:openapi/src/api/work_assignment_resource_api.dart';
import 'package:openapi/src/api/work_plan_resource_api.dart';

class Openapi {
  static const String basePath = r'http://192.168.20.101:8081';


  final Dio dio;
  final Serializers serializers;

  Openapi({
    Dio? dio,
    Serializers? serializers,
    String? basePathOverride,
    List<Interceptor>? interceptors,
  })  : this.serializers = serializers ?? standardSerializers,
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

  /// Removes the OAuth token associated with the given [name].
  ///
  /// If no [OAuthInterceptor] is registered or no token exists for the given
  /// [name], this method has no effect.
  void removeOAuthToken(String name) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor) as OAuthInterceptor).tokens.remove(name);
    }
  }

  void setBearerAuth(String name, String token) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens[name] = token;
    }
  }

  /// Removes the bearer authentication token associated with the given [name].
  ///
  /// If no [BearerAuthInterceptor] is registered or no token exists for the
  /// given [name], this method has no effect.
  void removeBearerAuth(String name) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens.remove(name);
    }
  }

  void setBasicAuth(String name, String username, String password) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor) as BasicAuthInterceptor).authInfo[name] = BasicAuthInfo(username, password);
    }
  }

  /// Removes the basic authentication credentials associated with the given [name].
  ///
  /// If no [BasicAuthInterceptor] is registered or no credentials exist for the
  /// given [name], this method has no effect.
  void removeBasicAuth(String name) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor) as BasicAuthInterceptor).authInfo.remove(name);
    }
  }

  void setApiKey(String name, String apiKey) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((element) => element is ApiKeyAuthInterceptor) as ApiKeyAuthInterceptor).apiKeys[name] = apiKey;
    }
  }

  /// Removes the API key associated with the given [name].
  ///
  /// If no [ApiKeyAuthInterceptor] is registered or no API key exists for the
  /// given [name], this method has no effect.
  void removeApiKey(String name) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((element) => element is ApiKeyAuthInterceptor) as ApiKeyAuthInterceptor).apiKeys.remove(name);
    }
  }

  /// Get AccountResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AccountResourceApi getAccountResourceApi() {
    return AccountResourceApi(dio, serializers);
  }

  /// Get AttachmentResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AttachmentResourceApi getAttachmentResourceApi() {
    return AttachmentResourceApi(dio, serializers);
  }

  /// Get AuthenticateControllerApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AuthenticateControllerApi getAuthenticateControllerApi() {
    return AuthenticateControllerApi(dio, serializers);
  }

  /// Get AuthorityResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AuthorityResourceApi getAuthorityResourceApi() {
    return AuthorityResourceApi(dio, serializers);
  }

  /// Get BudgetLedgerResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  BudgetLedgerResourceApi getBudgetLedgerResourceApi() {
    return BudgetLedgerResourceApi(dio, serializers);
  }

  /// Get CommentResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  CommentResourceApi getCommentResourceApi() {
    return CommentResourceApi(dio, serializers);
  }

  /// Get DepartmentResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  DepartmentResourceApi getDepartmentResourceApi() {
    return DepartmentResourceApi(dio, serializers);
  }

  /// Get GramaPanchayatResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  GramaPanchayatResourceApi getGramaPanchayatResourceApi() {
    return GramaPanchayatResourceApi(dio, serializers);
  }

  /// Get LocationResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  LocationResourceApi getLocationResourceApi() {
    return LocationResourceApi(dio, serializers);
  }

  /// Get MilestoneAuditResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  MilestoneAuditResourceApi getMilestoneAuditResourceApi() {
    return MilestoneAuditResourceApi(dio, serializers);
  }

  /// Get PointTransactionResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PointTransactionResourceApi getPointTransactionResourceApi() {
    return PointTransactionResourceApi(dio, serializers);
  }

  /// Get ProxyDelegationResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ProxyDelegationResourceApi getProxyDelegationResourceApi() {
    return ProxyDelegationResourceApi(dio, serializers);
  }

  /// Get PublicUserResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PublicUserResourceApi getPublicUserResourceApi() {
    return PublicUserResourceApi(dio, serializers);
  }

  /// Get TicketResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  TicketResourceApi getTicketResourceApi() {
    return TicketResourceApi(dio, serializers);
  }

  /// Get TicketStatusHistoryResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  TicketStatusHistoryResourceApi getTicketStatusHistoryResourceApi() {
    return TicketStatusHistoryResourceApi(dio, serializers);
  }

  /// Get TicketVoteResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  TicketVoteResourceApi getTicketVoteResourceApi() {
    return TicketVoteResourceApi(dio, serializers);
  }

  /// Get UserProfileResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  UserProfileResourceApi getUserProfileResourceApi() {
    return UserProfileResourceApi(dio, serializers);
  }

  /// Get UserResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  UserResourceApi getUserResourceApi() {
    return UserResourceApi(dio, serializers);
  }

  /// Get WardBudgetAllocationResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardBudgetAllocationResourceApi getWardBudgetAllocationResourceApi() {
    return WardBudgetAllocationResourceApi(dio, serializers);
  }

  /// Get WardDashboardResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardDashboardResourceApi getWardDashboardResourceApi() {
    return WardDashboardResourceApi(dio, serializers);
  }

  /// Get WardMemberRatingResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardMemberRatingResourceApi getWardMemberRatingResourceApi() {
    return WardMemberRatingResourceApi(dio, serializers);
  }

  /// Get WardProposalResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardProposalResourceApi getWardProposalResourceApi() {
    return WardProposalResourceApi(dio, serializers);
  }

  /// Get WardProposalVoteResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardProposalVoteResourceApi getWardProposalVoteResourceApi() {
    return WardProposalVoteResourceApi(dio, serializers);
  }

  /// Get WardResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardResourceApi getWardResourceApi() {
    return WardResourceApi(dio, serializers);
  }

  /// Get WardTenureResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WardTenureResourceApi getWardTenureResourceApi() {
    return WardTenureResourceApi(dio, serializers);
  }

  /// Get WorkAssignmentResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WorkAssignmentResourceApi getWorkAssignmentResourceApi() {
    return WorkAssignmentResourceApi(dio, serializers);
  }

  /// Get WorkPlanResourceApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WorkPlanResourceApi getWorkPlanResourceApi() {
    return WorkPlanResourceApi(dio, serializers);
  }
}
