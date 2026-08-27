import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// role, roleId, fullName, division, mainOrg, position, level,
/// GUID
/// fullName
/// userName
/// role
/// division
/// mainOrg
/// position
/// phone_number
/// pin
/// sessions_id
/// divisionId
/// appVersion

class StorageService {
  late final SharedPreferences _prefs;

  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  Future<bool> setBool(String key, bool value) async {
    return await _prefs.setBool(key, value);
  }

  Future<bool> setString(String key, String value) async {
    return await _prefs.setString(key, value);
  }

  String? getStringByKey(String key) {
    return _prefs.getString(key);
  }

  bool? getBoolByKey(String key) {
    return _prefs.getBool(key);
  }

  Future<void> deleteAllData() async {
    await _prefs.clear();
  }
}

class SecureStorageService {
  late final FlutterSecureStorage _secureStorage;

  SecureStorageService init() {
    _secureStorage = const FlutterSecureStorage();
    return this;
  }

  AndroidOptions _getAndroidOptions() => const AndroidOptions(
        encryptedSharedPreferences: true,
      );

  Future<void> writeSecureData(String key, String value) async {
    await _secureStorage.write(
        key: key, value: value, aOptions: _getAndroidOptions());
  }

  Future<String?> readSecureData(String key) async {
    var readData =
        await _secureStorage.read(key: key, aOptions: _getAndroidOptions());
    return readData;
  }

  Future<void> deleteSecureData(String key) async {
    await _secureStorage.delete(key: key, aOptions: _getAndroidOptions());
  }

  Future<void> deleteAllSecureData() async {
    await _secureStorage.deleteAll(aOptions: _getAndroidOptions());
  }

  /// Token
  Future<void> writeSecureToken(String accessToken, String refreshToken) async {
    await writeSecureData('accessToken', accessToken);
    await writeSecureData('refreshToken', refreshToken);
  }

  Future<String?> readSecureAccessToken() async {
    return await readSecureData('accessToken');
  }

  Future<List<String>> getDataOptionPAge() async {
    return [
      await readSecureData("role") ?? "",
      await readSecureData("fullName") ?? "",
      await readSecureData("division") ?? "",
      await readSecureData("mainOrg") ?? "",
      await readSecureData("position") ?? "",
    ];
  }
}
