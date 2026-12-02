//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:spotfix_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:spotfix_api/src/model/department_dto.dart';

class DepartmentResourceApi {

  final Dio _dio;

  const DepartmentResourceApi(this._dio);

  /// countDepartments
  /// 
  ///
  /// Parameters:
  /// * [idPeriodGreaterThan] 
  /// * [idPeriodLessThan] 
  /// * [idPeriodGreaterThanOrEqual] 
  /// * [idPeriodLessThanOrEqual] 
  /// * [idPeriodEquals] 
  /// * [idPeriodNotEquals] 
  /// * [idPeriodSpecified] 
  /// * [idPeriodIn] 
  /// * [idPeriodNotIn] 
  /// * [namePeriodContains] 
  /// * [namePeriodDoesNotContain] 
  /// * [namePeriodEquals] 
  /// * [namePeriodNotEquals] 
  /// * [namePeriodSpecified] 
  /// * [namePeriodIn] 
  /// * [namePeriodNotIn] 
  /// * [contactEmailPeriodContains] 
  /// * [contactEmailPeriodDoesNotContain] 
  /// * [contactEmailPeriodEquals] 
  /// * [contactEmailPeriodNotEquals] 
  /// * [contactEmailPeriodSpecified] 
  /// * [contactEmailPeriodIn] 
  /// * [contactEmailPeriodNotIn] 
  /// * [contactPhonePeriodContains] 
  /// * [contactPhonePeriodDoesNotContain] 
  /// * [contactPhonePeriodEquals] 
  /// * [contactPhonePeriodNotEquals] 
  /// * [contactPhonePeriodSpecified] 
  /// * [contactPhonePeriodIn] 
  /// * [contactPhonePeriodNotIn] 
  /// * [activePeriodEquals] 
  /// * [activePeriodNotEquals] 
  /// * [activePeriodSpecified] 
  /// * [activePeriodIn] 
  /// * [activePeriodNotIn] 
  /// * [distinct] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [int] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<int>> countDepartments({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? namePeriodContains,
    String? namePeriodDoesNotContain,
    String? namePeriodEquals,
    String? namePeriodNotEquals,
    bool? namePeriodSpecified,
    List<String>? namePeriodIn,
    List<String>? namePeriodNotIn,
    String? contactEmailPeriodContains,
    String? contactEmailPeriodDoesNotContain,
    String? contactEmailPeriodEquals,
    String? contactEmailPeriodNotEquals,
    bool? contactEmailPeriodSpecified,
    List<String>? contactEmailPeriodIn,
    List<String>? contactEmailPeriodNotIn,
    String? contactPhonePeriodContains,
    String? contactPhonePeriodDoesNotContain,
    String? contactPhonePeriodEquals,
    String? contactPhonePeriodNotEquals,
    bool? contactPhonePeriodSpecified,
    List<String>? contactPhonePeriodIn,
    List<String>? contactPhonePeriodNotIn,
    bool? activePeriodEquals,
    bool? activePeriodNotEquals,
    bool? activePeriodSpecified,
    List<bool>? activePeriodIn,
    List<bool>? activePeriodNotIn,
    bool? distinct,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/departments/count';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (namePeriodContains != null) r'name.contains': namePeriodContains,
      if (namePeriodDoesNotContain != null) r'name.doesNotContain': namePeriodDoesNotContain,
      if (namePeriodEquals != null) r'name.equals': namePeriodEquals,
      if (namePeriodNotEquals != null) r'name.notEquals': namePeriodNotEquals,
      if (namePeriodSpecified != null) r'name.specified': namePeriodSpecified,
      if (namePeriodIn != null) r'name.in': namePeriodIn,
      if (namePeriodNotIn != null) r'name.notIn': namePeriodNotIn,
      if (contactEmailPeriodContains != null) r'contactEmail.contains': contactEmailPeriodContains,
      if (contactEmailPeriodDoesNotContain != null) r'contactEmail.doesNotContain': contactEmailPeriodDoesNotContain,
      if (contactEmailPeriodEquals != null) r'contactEmail.equals': contactEmailPeriodEquals,
      if (contactEmailPeriodNotEquals != null) r'contactEmail.notEquals': contactEmailPeriodNotEquals,
      if (contactEmailPeriodSpecified != null) r'contactEmail.specified': contactEmailPeriodSpecified,
      if (contactEmailPeriodIn != null) r'contactEmail.in': contactEmailPeriodIn,
      if (contactEmailPeriodNotIn != null) r'contactEmail.notIn': contactEmailPeriodNotIn,
      if (contactPhonePeriodContains != null) r'contactPhone.contains': contactPhonePeriodContains,
      if (contactPhonePeriodDoesNotContain != null) r'contactPhone.doesNotContain': contactPhonePeriodDoesNotContain,
      if (contactPhonePeriodEquals != null) r'contactPhone.equals': contactPhonePeriodEquals,
      if (contactPhonePeriodNotEquals != null) r'contactPhone.notEquals': contactPhonePeriodNotEquals,
      if (contactPhonePeriodSpecified != null) r'contactPhone.specified': contactPhonePeriodSpecified,
      if (contactPhonePeriodIn != null) r'contactPhone.in': contactPhonePeriodIn,
      if (contactPhonePeriodNotIn != null) r'contactPhone.notIn': contactPhonePeriodNotIn,
      if (activePeriodEquals != null) r'active.equals': activePeriodEquals,
      if (activePeriodNotEquals != null) r'active.notEquals': activePeriodNotEquals,
      if (activePeriodSpecified != null) r'active.specified': activePeriodSpecified,
      if (activePeriodIn != null) r'active.in': activePeriodIn,
      if (activePeriodNotIn != null) r'active.notIn': activePeriodNotIn,
      if (distinct != null) r'distinct': distinct,
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    int? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<int, int>(rawData, 'int', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<int>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// createDepartment
  /// 
  ///
  /// Parameters:
  /// * [departmentDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [DepartmentDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<DepartmentDTO>> createDepartment({ 
    required DepartmentDTO departmentDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/departments';
    final _options = Options(
      method: r'POST',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(departmentDTO);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    DepartmentDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<DepartmentDTO, DepartmentDTO>(rawData, 'DepartmentDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<DepartmentDTO>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// deleteDepartment
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future]
  /// Throws [DioException] if API call or serialization fails
  Future<Response<void>> deleteDepartment({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/departments/{id}'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'DELETE',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return _response;
  }

  /// getAllDepartments
  /// 
  ///
  /// Parameters:
  /// * [idPeriodGreaterThan] 
  /// * [idPeriodLessThan] 
  /// * [idPeriodGreaterThanOrEqual] 
  /// * [idPeriodLessThanOrEqual] 
  /// * [idPeriodEquals] 
  /// * [idPeriodNotEquals] 
  /// * [idPeriodSpecified] 
  /// * [idPeriodIn] 
  /// * [idPeriodNotIn] 
  /// * [namePeriodContains] 
  /// * [namePeriodDoesNotContain] 
  /// * [namePeriodEquals] 
  /// * [namePeriodNotEquals] 
  /// * [namePeriodSpecified] 
  /// * [namePeriodIn] 
  /// * [namePeriodNotIn] 
  /// * [contactEmailPeriodContains] 
  /// * [contactEmailPeriodDoesNotContain] 
  /// * [contactEmailPeriodEquals] 
  /// * [contactEmailPeriodNotEquals] 
  /// * [contactEmailPeriodSpecified] 
  /// * [contactEmailPeriodIn] 
  /// * [contactEmailPeriodNotIn] 
  /// * [contactPhonePeriodContains] 
  /// * [contactPhonePeriodDoesNotContain] 
  /// * [contactPhonePeriodEquals] 
  /// * [contactPhonePeriodNotEquals] 
  /// * [contactPhonePeriodSpecified] 
  /// * [contactPhonePeriodIn] 
  /// * [contactPhonePeriodNotIn] 
  /// * [activePeriodEquals] 
  /// * [activePeriodNotEquals] 
  /// * [activePeriodSpecified] 
  /// * [activePeriodIn] 
  /// * [activePeriodNotIn] 
  /// * [distinct] 
  /// * [page] - Zero-based page index (0..N)
  /// * [size] - The size of the page to be returned
  /// * [sort] - Sorting criteria in the format: property,(asc|desc). Default sort order is ascending. Multiple sort criteria are supported.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [List<DepartmentDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<List<DepartmentDTO>>> getAllDepartments({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    List<int>? idPeriodIn,
    List<int>? idPeriodNotIn,
    String? namePeriodContains,
    String? namePeriodDoesNotContain,
    String? namePeriodEquals,
    String? namePeriodNotEquals,
    bool? namePeriodSpecified,
    List<String>? namePeriodIn,
    List<String>? namePeriodNotIn,
    String? contactEmailPeriodContains,
    String? contactEmailPeriodDoesNotContain,
    String? contactEmailPeriodEquals,
    String? contactEmailPeriodNotEquals,
    bool? contactEmailPeriodSpecified,
    List<String>? contactEmailPeriodIn,
    List<String>? contactEmailPeriodNotIn,
    String? contactPhonePeriodContains,
    String? contactPhonePeriodDoesNotContain,
    String? contactPhonePeriodEquals,
    String? contactPhonePeriodNotEquals,
    bool? contactPhonePeriodSpecified,
    List<String>? contactPhonePeriodIn,
    List<String>? contactPhonePeriodNotIn,
    bool? activePeriodEquals,
    bool? activePeriodNotEquals,
    bool? activePeriodSpecified,
    List<bool>? activePeriodIn,
    List<bool>? activePeriodNotIn,
    bool? distinct,
    int? page = 0,
    int? size = 20,
    List<String>? sort,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/departments';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (idPeriodGreaterThan != null) r'id.greaterThan': idPeriodGreaterThan,
      if (idPeriodLessThan != null) r'id.lessThan': idPeriodLessThan,
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': idPeriodGreaterThanOrEqual,
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': idPeriodLessThanOrEqual,
      if (idPeriodEquals != null) r'id.equals': idPeriodEquals,
      if (idPeriodNotEquals != null) r'id.notEquals': idPeriodNotEquals,
      if (idPeriodSpecified != null) r'id.specified': idPeriodSpecified,
      if (idPeriodIn != null) r'id.in': idPeriodIn,
      if (idPeriodNotIn != null) r'id.notIn': idPeriodNotIn,
      if (namePeriodContains != null) r'name.contains': namePeriodContains,
      if (namePeriodDoesNotContain != null) r'name.doesNotContain': namePeriodDoesNotContain,
      if (namePeriodEquals != null) r'name.equals': namePeriodEquals,
      if (namePeriodNotEquals != null) r'name.notEquals': namePeriodNotEquals,
      if (namePeriodSpecified != null) r'name.specified': namePeriodSpecified,
      if (namePeriodIn != null) r'name.in': namePeriodIn,
      if (namePeriodNotIn != null) r'name.notIn': namePeriodNotIn,
      if (contactEmailPeriodContains != null) r'contactEmail.contains': contactEmailPeriodContains,
      if (contactEmailPeriodDoesNotContain != null) r'contactEmail.doesNotContain': contactEmailPeriodDoesNotContain,
      if (contactEmailPeriodEquals != null) r'contactEmail.equals': contactEmailPeriodEquals,
      if (contactEmailPeriodNotEquals != null) r'contactEmail.notEquals': contactEmailPeriodNotEquals,
      if (contactEmailPeriodSpecified != null) r'contactEmail.specified': contactEmailPeriodSpecified,
      if (contactEmailPeriodIn != null) r'contactEmail.in': contactEmailPeriodIn,
      if (contactEmailPeriodNotIn != null) r'contactEmail.notIn': contactEmailPeriodNotIn,
      if (contactPhonePeriodContains != null) r'contactPhone.contains': contactPhonePeriodContains,
      if (contactPhonePeriodDoesNotContain != null) r'contactPhone.doesNotContain': contactPhonePeriodDoesNotContain,
      if (contactPhonePeriodEquals != null) r'contactPhone.equals': contactPhonePeriodEquals,
      if (contactPhonePeriodNotEquals != null) r'contactPhone.notEquals': contactPhonePeriodNotEquals,
      if (contactPhonePeriodSpecified != null) r'contactPhone.specified': contactPhonePeriodSpecified,
      if (contactPhonePeriodIn != null) r'contactPhone.in': contactPhonePeriodIn,
      if (contactPhonePeriodNotIn != null) r'contactPhone.notIn': contactPhonePeriodNotIn,
      if (activePeriodEquals != null) r'active.equals': activePeriodEquals,
      if (activePeriodNotEquals != null) r'active.notEquals': activePeriodNotEquals,
      if (activePeriodSpecified != null) r'active.specified': activePeriodSpecified,
      if (activePeriodIn != null) r'active.in': activePeriodIn,
      if (activePeriodNotIn != null) r'active.notIn': activePeriodNotIn,
      if (distinct != null) r'distinct': distinct,
      if (page != null) r'page': page,
      if (size != null) r'size': size,
      if (sort != null) r'sort': sort,
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    List<DepartmentDTO>? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<List<DepartmentDTO>, DepartmentDTO>(rawData, 'List<DepartmentDTO>', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<List<DepartmentDTO>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// getDepartment
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [DepartmentDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<DepartmentDTO>> getDepartment({ 
    required int id,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/departments/{id}'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    DepartmentDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<DepartmentDTO, DepartmentDTO>(rawData, 'DepartmentDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<DepartmentDTO>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// partialUpdateDepartment
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [departmentDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [DepartmentDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<DepartmentDTO>> partialUpdateDepartment({ 
    required int id,
    required DepartmentDTO departmentDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/departments/{id}'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'PATCH',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(departmentDTO);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    DepartmentDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<DepartmentDTO, DepartmentDTO>(rawData, 'DepartmentDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<DepartmentDTO>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// updateDepartment
  /// 
  ///
  /// Parameters:
  /// * [id] 
  /// * [departmentDTO] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [DepartmentDTO] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<DepartmentDTO>> updateDepartment({ 
    required int id,
    required DepartmentDTO departmentDTO,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/departments/{id}'.replaceAll('{' r'id' '}', id.toString());
    final _options = Options(
      method: r'PUT',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
_bodyData=jsonEncode(departmentDTO);
    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    DepartmentDTO? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<DepartmentDTO, DepartmentDTO>(rawData, 'DepartmentDTO', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<DepartmentDTO>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

}
