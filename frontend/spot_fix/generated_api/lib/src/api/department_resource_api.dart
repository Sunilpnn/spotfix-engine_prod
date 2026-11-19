//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:openapi/src/api_util.dart';
import 'package:openapi/src/model/department_dto.dart';

class DepartmentResourceApi {

  final Dio _dio;

  final Serializers _serializers;

  const DepartmentResourceApi(this._dio, this._serializers);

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
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? namePeriodContains,
    String? namePeriodDoesNotContain,
    String? namePeriodEquals,
    String? namePeriodNotEquals,
    bool? namePeriodSpecified,
    BuiltList<String>? namePeriodIn,
    BuiltList<String>? namePeriodNotIn,
    String? contactEmailPeriodContains,
    String? contactEmailPeriodDoesNotContain,
    String? contactEmailPeriodEquals,
    String? contactEmailPeriodNotEquals,
    bool? contactEmailPeriodSpecified,
    BuiltList<String>? contactEmailPeriodIn,
    BuiltList<String>? contactEmailPeriodNotIn,
    String? contactPhonePeriodContains,
    String? contactPhonePeriodDoesNotContain,
    String? contactPhonePeriodEquals,
    String? contactPhonePeriodNotEquals,
    bool? contactPhonePeriodSpecified,
    BuiltList<String>? contactPhonePeriodIn,
    BuiltList<String>? contactPhonePeriodNotIn,
    bool? activePeriodEquals,
    bool? activePeriodNotEquals,
    bool? activePeriodSpecified,
    BuiltList<bool>? activePeriodIn,
    BuiltList<bool>? activePeriodNotIn,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': encodeQueryParameter(_serializers, idPeriodGreaterThan, const FullType(int)),
      if (idPeriodLessThan != null) r'id.lessThan': encodeQueryParameter(_serializers, idPeriodLessThan, const FullType(int)),
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': encodeQueryParameter(_serializers, idPeriodGreaterThanOrEqual, const FullType(int)),
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': encodeQueryParameter(_serializers, idPeriodLessThanOrEqual, const FullType(int)),
      if (idPeriodEquals != null) r'id.equals': encodeQueryParameter(_serializers, idPeriodEquals, const FullType(int)),
      if (idPeriodNotEquals != null) r'id.notEquals': encodeQueryParameter(_serializers, idPeriodNotEquals, const FullType(int)),
      if (idPeriodSpecified != null) r'id.specified': encodeQueryParameter(_serializers, idPeriodSpecified, const FullType(bool)),
      if (idPeriodIn != null) r'id.in': encodeCollectionQueryParameter<int>(_serializers, idPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (idPeriodNotIn != null) r'id.notIn': encodeCollectionQueryParameter<int>(_serializers, idPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (namePeriodContains != null) r'name.contains': encodeQueryParameter(_serializers, namePeriodContains, const FullType(String)),
      if (namePeriodDoesNotContain != null) r'name.doesNotContain': encodeQueryParameter(_serializers, namePeriodDoesNotContain, const FullType(String)),
      if (namePeriodEquals != null) r'name.equals': encodeQueryParameter(_serializers, namePeriodEquals, const FullType(String)),
      if (namePeriodNotEquals != null) r'name.notEquals': encodeQueryParameter(_serializers, namePeriodNotEquals, const FullType(String)),
      if (namePeriodSpecified != null) r'name.specified': encodeQueryParameter(_serializers, namePeriodSpecified, const FullType(bool)),
      if (namePeriodIn != null) r'name.in': encodeCollectionQueryParameter<String>(_serializers, namePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (namePeriodNotIn != null) r'name.notIn': encodeCollectionQueryParameter<String>(_serializers, namePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contactEmailPeriodContains != null) r'contactEmail.contains': encodeQueryParameter(_serializers, contactEmailPeriodContains, const FullType(String)),
      if (contactEmailPeriodDoesNotContain != null) r'contactEmail.doesNotContain': encodeQueryParameter(_serializers, contactEmailPeriodDoesNotContain, const FullType(String)),
      if (contactEmailPeriodEquals != null) r'contactEmail.equals': encodeQueryParameter(_serializers, contactEmailPeriodEquals, const FullType(String)),
      if (contactEmailPeriodNotEquals != null) r'contactEmail.notEquals': encodeQueryParameter(_serializers, contactEmailPeriodNotEquals, const FullType(String)),
      if (contactEmailPeriodSpecified != null) r'contactEmail.specified': encodeQueryParameter(_serializers, contactEmailPeriodSpecified, const FullType(bool)),
      if (contactEmailPeriodIn != null) r'contactEmail.in': encodeCollectionQueryParameter<String>(_serializers, contactEmailPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contactEmailPeriodNotIn != null) r'contactEmail.notIn': encodeCollectionQueryParameter<String>(_serializers, contactEmailPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contactPhonePeriodContains != null) r'contactPhone.contains': encodeQueryParameter(_serializers, contactPhonePeriodContains, const FullType(String)),
      if (contactPhonePeriodDoesNotContain != null) r'contactPhone.doesNotContain': encodeQueryParameter(_serializers, contactPhonePeriodDoesNotContain, const FullType(String)),
      if (contactPhonePeriodEquals != null) r'contactPhone.equals': encodeQueryParameter(_serializers, contactPhonePeriodEquals, const FullType(String)),
      if (contactPhonePeriodNotEquals != null) r'contactPhone.notEquals': encodeQueryParameter(_serializers, contactPhonePeriodNotEquals, const FullType(String)),
      if (contactPhonePeriodSpecified != null) r'contactPhone.specified': encodeQueryParameter(_serializers, contactPhonePeriodSpecified, const FullType(bool)),
      if (contactPhonePeriodIn != null) r'contactPhone.in': encodeCollectionQueryParameter<String>(_serializers, contactPhonePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contactPhonePeriodNotIn != null) r'contactPhone.notIn': encodeCollectionQueryParameter<String>(_serializers, contactPhonePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (activePeriodEquals != null) r'active.equals': encodeQueryParameter(_serializers, activePeriodEquals, const FullType(bool)),
      if (activePeriodNotEquals != null) r'active.notEquals': encodeQueryParameter(_serializers, activePeriodNotEquals, const FullType(bool)),
      if (activePeriodSpecified != null) r'active.specified': encodeQueryParameter(_serializers, activePeriodSpecified, const FullType(bool)),
      if (activePeriodIn != null) r'active.in': encodeCollectionQueryParameter<bool>(_serializers, activePeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (activePeriodNotIn != null) r'active.notIn': encodeCollectionQueryParameter<bool>(_serializers, activePeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (distinct != null) r'distinct': encodeQueryParameter(_serializers, distinct, const FullType(bool)),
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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : rawResponse as int;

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
      const _type = FullType(DepartmentDTO);
      _bodyData = _serializers.serialize(departmentDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(DepartmentDTO),
      ) as DepartmentDTO;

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
    final _path = r'/api/departments/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
  /// Returns a [Future] containing a [Response] with a [BuiltList<DepartmentDTO>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<DepartmentDTO>>> getAllDepartments({ 
    int? idPeriodGreaterThan,
    int? idPeriodLessThan,
    int? idPeriodGreaterThanOrEqual,
    int? idPeriodLessThanOrEqual,
    int? idPeriodEquals,
    int? idPeriodNotEquals,
    bool? idPeriodSpecified,
    BuiltList<int>? idPeriodIn,
    BuiltList<int>? idPeriodNotIn,
    String? namePeriodContains,
    String? namePeriodDoesNotContain,
    String? namePeriodEquals,
    String? namePeriodNotEquals,
    bool? namePeriodSpecified,
    BuiltList<String>? namePeriodIn,
    BuiltList<String>? namePeriodNotIn,
    String? contactEmailPeriodContains,
    String? contactEmailPeriodDoesNotContain,
    String? contactEmailPeriodEquals,
    String? contactEmailPeriodNotEquals,
    bool? contactEmailPeriodSpecified,
    BuiltList<String>? contactEmailPeriodIn,
    BuiltList<String>? contactEmailPeriodNotIn,
    String? contactPhonePeriodContains,
    String? contactPhonePeriodDoesNotContain,
    String? contactPhonePeriodEquals,
    String? contactPhonePeriodNotEquals,
    bool? contactPhonePeriodSpecified,
    BuiltList<String>? contactPhonePeriodIn,
    BuiltList<String>? contactPhonePeriodNotIn,
    bool? activePeriodEquals,
    bool? activePeriodNotEquals,
    bool? activePeriodSpecified,
    BuiltList<bool>? activePeriodIn,
    BuiltList<bool>? activePeriodNotIn,
    bool? distinct,
    int? page = 0,
    int? size = 20,
    BuiltList<String>? sort,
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
      if (idPeriodGreaterThan != null) r'id.greaterThan': encodeQueryParameter(_serializers, idPeriodGreaterThan, const FullType(int)),
      if (idPeriodLessThan != null) r'id.lessThan': encodeQueryParameter(_serializers, idPeriodLessThan, const FullType(int)),
      if (idPeriodGreaterThanOrEqual != null) r'id.greaterThanOrEqual': encodeQueryParameter(_serializers, idPeriodGreaterThanOrEqual, const FullType(int)),
      if (idPeriodLessThanOrEqual != null) r'id.lessThanOrEqual': encodeQueryParameter(_serializers, idPeriodLessThanOrEqual, const FullType(int)),
      if (idPeriodEquals != null) r'id.equals': encodeQueryParameter(_serializers, idPeriodEquals, const FullType(int)),
      if (idPeriodNotEquals != null) r'id.notEquals': encodeQueryParameter(_serializers, idPeriodNotEquals, const FullType(int)),
      if (idPeriodSpecified != null) r'id.specified': encodeQueryParameter(_serializers, idPeriodSpecified, const FullType(bool)),
      if (idPeriodIn != null) r'id.in': encodeCollectionQueryParameter<int>(_serializers, idPeriodIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (idPeriodNotIn != null) r'id.notIn': encodeCollectionQueryParameter<int>(_serializers, idPeriodNotIn, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
      if (namePeriodContains != null) r'name.contains': encodeQueryParameter(_serializers, namePeriodContains, const FullType(String)),
      if (namePeriodDoesNotContain != null) r'name.doesNotContain': encodeQueryParameter(_serializers, namePeriodDoesNotContain, const FullType(String)),
      if (namePeriodEquals != null) r'name.equals': encodeQueryParameter(_serializers, namePeriodEquals, const FullType(String)),
      if (namePeriodNotEquals != null) r'name.notEquals': encodeQueryParameter(_serializers, namePeriodNotEquals, const FullType(String)),
      if (namePeriodSpecified != null) r'name.specified': encodeQueryParameter(_serializers, namePeriodSpecified, const FullType(bool)),
      if (namePeriodIn != null) r'name.in': encodeCollectionQueryParameter<String>(_serializers, namePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (namePeriodNotIn != null) r'name.notIn': encodeCollectionQueryParameter<String>(_serializers, namePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contactEmailPeriodContains != null) r'contactEmail.contains': encodeQueryParameter(_serializers, contactEmailPeriodContains, const FullType(String)),
      if (contactEmailPeriodDoesNotContain != null) r'contactEmail.doesNotContain': encodeQueryParameter(_serializers, contactEmailPeriodDoesNotContain, const FullType(String)),
      if (contactEmailPeriodEquals != null) r'contactEmail.equals': encodeQueryParameter(_serializers, contactEmailPeriodEquals, const FullType(String)),
      if (contactEmailPeriodNotEquals != null) r'contactEmail.notEquals': encodeQueryParameter(_serializers, contactEmailPeriodNotEquals, const FullType(String)),
      if (contactEmailPeriodSpecified != null) r'contactEmail.specified': encodeQueryParameter(_serializers, contactEmailPeriodSpecified, const FullType(bool)),
      if (contactEmailPeriodIn != null) r'contactEmail.in': encodeCollectionQueryParameter<String>(_serializers, contactEmailPeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contactEmailPeriodNotIn != null) r'contactEmail.notIn': encodeCollectionQueryParameter<String>(_serializers, contactEmailPeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contactPhonePeriodContains != null) r'contactPhone.contains': encodeQueryParameter(_serializers, contactPhonePeriodContains, const FullType(String)),
      if (contactPhonePeriodDoesNotContain != null) r'contactPhone.doesNotContain': encodeQueryParameter(_serializers, contactPhonePeriodDoesNotContain, const FullType(String)),
      if (contactPhonePeriodEquals != null) r'contactPhone.equals': encodeQueryParameter(_serializers, contactPhonePeriodEquals, const FullType(String)),
      if (contactPhonePeriodNotEquals != null) r'contactPhone.notEquals': encodeQueryParameter(_serializers, contactPhonePeriodNotEquals, const FullType(String)),
      if (contactPhonePeriodSpecified != null) r'contactPhone.specified': encodeQueryParameter(_serializers, contactPhonePeriodSpecified, const FullType(bool)),
      if (contactPhonePeriodIn != null) r'contactPhone.in': encodeCollectionQueryParameter<String>(_serializers, contactPhonePeriodIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (contactPhonePeriodNotIn != null) r'contactPhone.notIn': encodeCollectionQueryParameter<String>(_serializers, contactPhonePeriodNotIn, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
      if (activePeriodEquals != null) r'active.equals': encodeQueryParameter(_serializers, activePeriodEquals, const FullType(bool)),
      if (activePeriodNotEquals != null) r'active.notEquals': encodeQueryParameter(_serializers, activePeriodNotEquals, const FullType(bool)),
      if (activePeriodSpecified != null) r'active.specified': encodeQueryParameter(_serializers, activePeriodSpecified, const FullType(bool)),
      if (activePeriodIn != null) r'active.in': encodeCollectionQueryParameter<bool>(_serializers, activePeriodIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (activePeriodNotIn != null) r'active.notIn': encodeCollectionQueryParameter<bool>(_serializers, activePeriodNotIn, const FullType(BuiltList, [FullType(bool)]), format: ListFormat.multi,),
      if (distinct != null) r'distinct': encodeQueryParameter(_serializers, distinct, const FullType(bool)),
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(int)),
      if (size != null) r'size': encodeQueryParameter(_serializers, size, const FullType(int)),
      if (sort != null) r'sort': encodeCollectionQueryParameter<String>(_serializers, sort, const FullType(BuiltList, [FullType(String)]), format: ListFormat.multi,),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<DepartmentDTO>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(DepartmentDTO)]),
      ) as BuiltList<DepartmentDTO>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<DepartmentDTO>>(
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
    final _path = r'/api/departments/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(DepartmentDTO),
      ) as DepartmentDTO;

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
    final _path = r'/api/departments/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(DepartmentDTO);
      _bodyData = _serializers.serialize(departmentDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(DepartmentDTO),
      ) as DepartmentDTO;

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
    final _path = r'/api/departments/{id}'.replaceAll('{' r'id' '}', encodeQueryParameter(_serializers, id, const FullType(int)).toString());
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
      const _type = FullType(DepartmentDTO);
      _bodyData = _serializers.serialize(departmentDTO, specifiedType: _type);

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
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(DepartmentDTO),
      ) as DepartmentDTO;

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
