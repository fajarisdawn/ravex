// ignore_for_file: file_names

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class Network extends InterceptorsWrapper {
  Future<String> serializeContent(ResponseType type, dynamic content) async {
    switch (type) {
      case ResponseType.plain:
        return content;
      case ResponseType.json:
        return jsonEncode(content);
      default:
        throw UnsupportedError('Response type not supported : $type.');
    }
  }

  dynamic deserializeContent(ResponseType type, String? content) {
    switch (type) {
      case ResponseType.plain:
        return (content != null) ? content : null;
      case ResponseType.json:
        return (content != null) ? jsonDecode(content) : null;
      default:
        throw UnsupportedError('Response type not supported : $type.');
    }
  }

  Future<void> saveResponse(Response response) async {
    if (response.statusCode == 200) {
      final SharedPreferences sp = await SharedPreferences.getInstance();
      final data = await serializeContent(
        response.requestOptions.responseType,
        response.data,
      );
      String dataKey = "${response.requestOptions.uri.toString()}_data";
      sp.setString(dataKey, data);
    }
  }

  Future<Response?> loadResponse(DioException err) async {
    final SharedPreferences sp = await SharedPreferences.getInstance();
    String dataKey = "${err.requestOptions.uri.toString()}_data";
    String? data = sp.getString(dataKey);

    if (data != null) {
      Response response = Response(requestOptions: err.requestOptions);
      response.statusCode = 200;
      response.data = deserializeContent(ResponseType.json, data);
      return response;
    }
    return null;
  }

  @override
  Future onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.baseUrl = 'https://api.coingecko.com/api/v3/';
    return super.onRequest(options, handler);
  }

  @override
  Future onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    await saveResponse(response);

    // print("RESPONSE \n $response");
    return super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.unknown) {
      Response? response = await loadResponse(err);
      if (response != null) {
        handler.resolve(response);
        return;
      }
    }
    super.onError(err, handler);
  }
}
