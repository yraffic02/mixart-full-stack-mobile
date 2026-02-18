import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../constants/api_constants.dart';
import '../errors/app_exception.dart';

class ApiClient {
  ApiClient({String? baseUrl})
      : _baseUrl = baseUrl ?? ApiConstants.baseUrl;

  final String _baseUrl;
  String? _token;

  void setToken(String? token) => _token = token;

  Map<String, String> get _headers {
    final headers = {'Content-Type': 'application/json', 'Accept': 'application/json'};
    if (_token != null && _token!.isNotEmpty) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  Uri _uri(String path, [Map<String, dynamic>? queryParameters]) {
    var url = '$_baseUrl$path';
    if (queryParameters != null && queryParameters.isNotEmpty) {
      url += '?${queryParameters.entries.map((e) => '${e.key}=${e.value}').join('&')}';
    }
    return Uri.parse(url);
  }

  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters}) async {
    final uri = _uri(path, queryParameters);
    log('🌐 GET $uri', name: 'API');
    log('Headers: $_headers', name: 'API');

    try {
      final r = await http
          .get(uri, headers: _headers)
          .timeout(const Duration(seconds: 10));

      log('📥 Response ${r.statusCode} ${uri.path}', name: 'API');
      log('Body: ${r.body}', name: 'API');

      _checkStatus(r);
      return _parseResponse(r.body);
    } on AppException {
      rethrow;
    } catch (e) {
      log('❌ GET $uri - $e', name: 'API');
      throw _toAppException(e);
    }
  }

  Future<dynamic> post(String path, {Object? data}) async {
    final uri = _uri(path);
    final body = data != null ? jsonEncode(data) : null;
    log('🌐 POST $uri', name: 'API');
    log('Headers: $_headers', name: 'API');
    log('Body: $body', name: 'API');

    try {
      final r = await http
          .post(uri, headers: _headers, body: body)
          .timeout(const Duration(seconds: 10));

      log('📥 Response ${r.statusCode} ${uri.path}', name: 'API');
      log('Body: ${r.body}', name: 'API');

      _checkStatus(r);
      return _parseResponse(r.body);
    } on AppException {
      rethrow;
    } catch (e) {
      log('❌ POST $uri - $e', name: 'API');
      throw _toAppException(e);
    }
  }

  Future<dynamic> put(String path, {Object? data}) async {
    final uri = _uri(path);
    final body = data != null ? jsonEncode(data) : null;
    log('🌐 PUT $uri', name: 'API');
    log('Headers: $_headers', name: 'API');
    log('Body: $body', name: 'API');

    try {
      final r = await http
          .put(uri, headers: _headers, body: body)
          .timeout(const Duration(seconds: 10));

      log('📥 Response ${r.statusCode} ${uri.path}', name: 'API');
      log('Body: ${r.body}', name: 'API');

      _checkStatus(r);
      return _parseResponse(r.body);
    } on AppException {
      rethrow;
    } catch (e) {
      log('❌ PUT $uri - $e', name: 'API');
      throw _toAppException(e);
    }
  }

  void _checkStatus(http.Response r) {
    if (r.statusCode >= 200 && r.statusCode < 300) return;

    String? message;
    try {
      final m = jsonDecode(r.body) as Map<String, dynamic>?;
      message = m?['message'] as String?;
    } catch (_) {}

    if (r.statusCode == 401) throw const UnauthorizedException();
    if (r.statusCode >= 500) throw const ServerException();
    throw ValidationException(message ?? 'Erro ${r.statusCode}');
  }

  AppException _toAppException(Object e) {
    if (e is AppException) return e;
    if (e is TimeoutException || e is SocketException || e is IOException) {
      return const NetworkException();
    }
    return ValidationException(e.toString());
  }

  dynamic _parseResponse(String body) {
    if (body.isEmpty) return null;
    try {
      final decoded = jsonDecode(body);
      return decoded;
    } catch (e) {
      log('Parse error: $e', name: 'API');
      rethrow;
    }
  }
}
