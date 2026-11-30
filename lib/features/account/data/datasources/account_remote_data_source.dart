import 'package:dio/dio.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/utils/json_parsing.dart';
import '../../domain/entities/fan.dart';
import '../models/fan_model.dart';

class AccountRemoteDataSource {
  AccountRemoteDataSource(this._dio);

  final Dio _dio;

  Future<({String token, Fan fan})> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String deviceName,
  }) => _auth(ApiEndpoints.accountRegister, {
    'name': name,
    'email': email,
    'password': password,
    'password_confirmation': passwordConfirmation,
    'device_name': deviceName,
  });

  Future<({String token, Fan fan})> login({
    required String email,
    required String password,
    required String deviceName,
  }) => _auth(ApiEndpoints.accountLogin, {
    'email': email,
    'password': password,
    'device_name': deviceName,
  });

  Future<({String token, Fan fan})> _auth(String path, Json body) async {
    final response = await _dio.post<Object?>(path, data: body);
    final data = asMap(dataOf(response.data));
    final token = asString(data['token']);
    if (token.isEmpty) throw const ParsingException('missing token');
    return (token: token, fan: FanModel.fromJson(data['user']));
  }

  Future<Fan> me() async {
    final response = await _dio.get<Object?>(ApiEndpoints.accountMe);
    return FanModel.fromJson(dataOf(response.data));
  }

  Future<Fan> updateProfile({
    required String name,
    String? favoritePlayer,
  }) async {
    final response = await _dio.put<Object?>(
      ApiEndpoints.accountProfile,
      data: {'name': name, 'favorite_player': favoritePlayer},
    );
    return FanModel.fromJson(dataOf(response.data));
  }

  Future<void> changePassword({
    required String currentPassword,
    required String password,
    required String passwordConfirmation,
  }) => _dio.put<Object?>(
    ApiEndpoints.accountPassword,
    data: {
      'current_password': currentPassword,
      'password': password,
      'password_confirmation': passwordConfirmation,
    },
  );

  Future<void> logout() => _dio.post<Object?>(ApiEndpoints.accountLogout);

  Future<void> deleteAccount(String password) =>
      _dio.delete<Object?>(ApiEndpoints.account, data: {'password': password});
}
