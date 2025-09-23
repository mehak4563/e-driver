import 'dart:convert';
import 'dart:io';

import 'package:edriver_updated/src/core/exceptions/exceptions.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
mixin ResponseHandlersMixin {
  ///
  /// This is a generic function for handling the API call responses based on status code
  ///
  // @protected
  // filterResponse(dynamic response) {
  //   try {
  //     appPrint("\n");
  //     appPrint("Response: ${response.body}\n");
  //     appPrint("Status Code: ${response.statusCode}");
  //     appPrint("\n");
  //     if (response.statusCode == 200 || response.statusCode < 300) {
  //       return _onSuccess(response);
  //     }
  //     if (response.statusCode == 400) return _onBadRequest(response);
  //     if (response.statusCode == 401) return _onUnAuthorized(response);
  //     if (response.statusCode == 403) return _onForbidden(response);
  //     if (response.statusCode == 422) return _onInvalidRequest(response);
  //     if (response.statusCode == 404) return _onNotFound(response);
  //     if (response.statusCode >= 500) return _onServerError(response);
  //     return _onUnknownError();
  //   } on SocketException {
  //     throw NoInternetException();
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  @protected
  filterResponse(dynamic response) async {
    try {
      if (response is StreamedResponse) {
        response = await _convertStreamedResponse(response);
      }
      appPrint("\n");
      appPrint("Response: ${response.body}\n");
      appPrint("Status Code: ${response.statusCode}");
      appPrint("\n");
      if (response.statusCode == 200 || response.statusCode < 300) {
        return _onSuccess(response);
      }
      if (response.statusCode == 400) return _onBadRequest(response);
      if (response.statusCode == 401) return _onUnAuthorized(response);
      if (response.statusCode == 403) return _onForbidden(response);
      if (response.statusCode == 422) return _onInvalidRequest(response);
      if (response.statusCode == 404) return _onNotFound(response);
      if (response.statusCode >= 500) return _onServerError(response);
      return _onUnknownError();
    } on SocketException {
      throw NoInternetException();
    } catch (e) {
      rethrow;
    }
  }

  ///
  /// This will handle response on 200  status code
  ///
  _onSuccess(Response response) {
    return response.body;
  }

  ///
  /// This will handle response on 500 or above status code
  ///
  _onServerError(Response response) {
    var error = _handleError(response.body);
    throw ServerException(error);
  }

  ///
  /// This will handle response on 401
  ///
  _onUnAuthorized(Response response) {
    throw UnAuthException(_handleError(response.body));
  }

  ///
  /// This will handle response on 403 status code
  ///
  _onForbidden(Response response) {
    throw ForbiddenException(_handleError(response.body));
  }

  ///
  /// This will handle response on 400 or above status code
  ///
  _onBadRequest(Response response) {
    throw BadRequestException(_handleError(response.body));
  }

  ///
  /// This will handle unknown errors or exception
  ///
  _onUnknownError() {
    throw UnknownException("Something went wrong");
  }

  ///
  /// This will handle response on 404 status code
  ///
  _onNotFound(Response response) {
    throw NoDataException(_handleError(response.body));
  }

  ///
  /// This will handle response on 422 status code
  ///
  _onInvalidRequest(Response response) {
    throw InvalidRequestException(_handleError(response.body));
  }

  String _handleError(String response) {
    final Map<String, dynamic> res = json.decode(response);
    appPrint('Response: $res');
    var error = res['message'];
    appPrint('Error: $error : ${error.runtimeType}');
    if (error is List) {
      return _extractErrors(error);
    }
    return error;
  }

  String _extractErrors(List errors) {
    String errorMsg = '';
    for (String error in errors) {
      errorMsg += errors.length > 1 ? '\n• $error\n' : '• $error';
    }
    return errorMsg;
  }

  Future<Response> _convertStreamedResponse(
      StreamedResponse streamedResponse) async {
    final responseBytes = await streamedResponse.stream.toBytes();
    final responseString = utf8.decode(responseBytes);
    return Response(
      responseString,
      streamedResponse.statusCode,
      headers: streamedResponse.headers,
    );
  }
}
