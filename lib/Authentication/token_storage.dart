import 'package:flutter_secure_storage/flutter_secure_storage.dart';


// class TokenStorage {
//   static const _storage = FlutterSecureStorage();

//   static const _accessTokenKey = "ACCESS_TOKEN";
//   static const _refreshTokenKey = "REFRESH_TOKEN";

//   static Future<void> saveTokens(String accessToken, String refreshToken) async {
//     await _storage.write(key: _accessTokenKey, value: accessToken);
//     await _storage.write(key: _refreshTokenKey, value: refreshToken);
//   }

//   static Future<String?> getAccessToken() async =>
//       await _storage.read(key: _accessTokenKey);

//   static Future<String?> getRefreshToken() async =>
//       await _storage.read(key: _refreshTokenKey);

//   static Future<void> clearTokens() async {
//     await _storage.delete(key: _accessTokenKey);
//     await _storage.delete(key: _refreshTokenKey);
//   }
// }


class TokenStorage {
  static const _storage = FlutterSecureStorage();
  static const _key = "jwt_token";

  /// Save token
  static Future<void> saveToken(String token) async {
    await _storage.write(key: _key, value: token);
  }

  /// Read token
  static Future<String?> getToken() async {
    return await _storage.read(key: _key);
  }

  /// Delete token
  static Future<void> clearToken() async {
    await _storage.delete(key: _key);
  }
}
