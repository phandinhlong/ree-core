import 'dart:io';

import 'package:app_core/src/http/http_client_wrapper.dart';
import 'package:dio/dio.dart';

class HttpError extends DioError {
  final ErrorMessageParser? _errorMessageParser;

  HttpError({
    required DioException dioException,
    ErrorMessageParser? errorMessageParser,
  })  : _errorMessageParser = errorMessageParser,
        super(
        requestOptions: dioException.requestOptions,
        response: dioException.response,
        type: dioException.type,
        error: dioException.error,
        message: dioException.message,
      );

  @override
  String get message {
    if (error is SocketException) {
      return "Cannot connect to server. Please check network and try again!";
    }

    final parsedMessage = _errorMessageParser?.call(httpError: this);
    if (parsedMessage != null && parsedMessage.isNotEmpty) {
      return parsedMessage;
    }

    return super.message ?? "Unexpected network error";
  }

  @override
  String toString() => message;
}

String? laravelErrorMessageParser({
  required HttpError httpError,
}) {
  if (httpError.response?.data is Map) {
    final Map data = httpError.response?.data as Map;
    if (data.containsKey("message")) {
      return data["message"].toString();
    } else {
      final StringBuffer buffer = StringBuffer();
      data.forEach((key, value) {
        if (buffer.isNotEmpty) {
          buffer.write("\n");
        }
        if (value is List) {
          buffer.write(value.join("\n"));
        } else {
          buffer.write(value);
        }
      });
      return buffer.toString();
    }
  }
  return null;
}
