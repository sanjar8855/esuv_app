import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../config/constants.dart';

final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

class StorageService {
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Token management (secure)
  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: AppConstants.keyToken, value: token);
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: AppConstants.keyToken);
  }

  Future<void> clearToken() async {
    await _secureStorage.delete(key: AppConstants.keyToken);
  }

  // User data (secure)
  Future<void> saveUserData(String userData) async {
    await _secureStorage.write(key: AppConstants.keyUser, value: userData);
  }

  Future<String?> getUserData() async {
    return await _secureStorage.read(key: AppConstants.keyUser);
  }

  Future<void> clearUserData() async {
    await _secureStorage.delete(key: AppConstants.keyUser);
  }

  // Remember me (non-secure)
  Future<void> setRememberMe(bool value) async {
    await _prefs?.setBool(AppConstants.keyRememberMe, value);
  }

  Future<bool> getRememberMe() async {
    return _prefs?.getBool(AppConstants.keyRememberMe) ?? false;
  }

  // Clear all data
  Future<void> clearAll() async {
    await _secureStorage.deleteAll();
    await _prefs?.clear();
  }

  // Generic methods
  Future<void> setString(String key, String value) async {
    await _prefs?.setString(key, value);
  }

  Future<String?> getString(String key) async {
    return _prefs?.getString(key);
  }

  Future<void> setInt(String key, int value) async {
    await _prefs?.setInt(key, value);
  }

  Future<int?> getInt(String key) async {
    return _prefs?.getInt(key);
  }

  Future<void> setBool(String key, bool value) async {
    await _prefs?.setBool(key, value);
  }

  Future<bool?> getBool(String key) async {
    return _prefs?.getBool(key);
  }

  Future<void> remove(String key) async {
    await _prefs?.remove(key);
  }
}
