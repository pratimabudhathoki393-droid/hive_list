// File: lib/utils/token_storage.dart
import 'package:get_storage/get_storage.dart';

class TokenStorage {
  static final _box = GetStorage();
  static const _accessTokenKey = "accessToken";

  static String getToken() {
    return _box.read(_accessTokenKey) ;
  }

  static Future<void> saveToken(String token) async {
    await _box.write(_accessTokenKey, token);
  }

  static Future<void> clearToken() async {
    await _box.remove(_accessTokenKey);
  }
}
