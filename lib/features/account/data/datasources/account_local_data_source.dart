import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/storage/secure_token_storage.dart';
import '../../../../core/utils/json_parsing.dart';
import '../../domain/entities/fan.dart';
import '../models/fan_model.dart';

/// Fan token (secure storage) + last known profile (for offline restore).
class AccountLocalDataSource {
  AccountLocalDataSource(this._tokens, this._prefs);

  static const String _fanKey = 'fan_user';

  final TokenStorage _tokens;
  final SharedPreferences _prefs;

  Future<String?> readToken() => _tokens.read();

  Future<void> save(String token, Fan fan) async {
    await _tokens.write(token);
    await saveFan(fan);
  }

  Future<void> saveFan(Fan fan) =>
      _prefs.setString(_fanKey, jsonEncode(FanModel.toJson(fan)));

  Fan? readFan() {
    final raw = _prefs.getString(_fanKey);
    if (raw == null) return null;
    try {
      return FanModel.fromJson(asMap(jsonDecode(raw)));
    } on FormatException {
      return null;
    }
  }

  Future<void> clear() async {
    await _tokens.clear();
    await _prefs.remove(_fanKey);
  }
}
