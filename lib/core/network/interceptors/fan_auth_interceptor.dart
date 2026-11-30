import 'dart:async';

import 'package:dio/dio.dart';

import '../../storage/secure_token_storage.dart';
import '../api_endpoints.dart';

/// Adds the fan account token to `/account/*` requests and reports expired
/// sessions. Kept apart from [AuthInterceptor] so the admin and fan sessions
/// never mix.
class FanAuthInterceptor extends Interceptor {
  FanAuthInterceptor(this._tokens);

  static const int _unauthorized = 401;

  final TokenStorage _tokens;
  final StreamController<void> _expired = StreamController<void>.broadcast();

  /// Fires when an account request returns 401 (token already cleared).
  Stream<void> get sessionExpired => _expired.stream;

  static bool isAccountPath(String path) =>
      path.startsWith(ApiEndpoints.accountPrefix);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (isAccountPath(options.path)) {
      final token = await _tokens.read();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final path = err.requestOptions.path;
    final isSessionCall =
        isAccountPath(path) &&
        !ApiEndpoints.accountCredentialEndpoints.contains(path);
    if (err.response?.statusCode == _unauthorized && isSessionCall) {
      await _tokens.clear();
      _expired.add(null);
    }
    handler.next(err);
  }

  Future<void> dispose() => _expired.close();
}
