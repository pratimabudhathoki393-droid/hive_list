
import 'package:get_storage/get_storage.dart';
import 'package:ns_devil/core/utils/storage_key.dart';


class AppStorage {
  static final _box = GetStorage();

  // Save city IDs
  static void saveCityIds({required int fromId, required int toId}) {
    _box.write(StorageKeys.fromCityId, fromId);
    _box.write(StorageKeys.toCityId, toId);
  }

  static int? getFromCityId() => _box.read(StorageKeys.fromCityId);
  static int? getToCityId() => _box.read(StorageKeys.toCityId);

  // Save token
  static void saveToken(String token) => _box.write(StorageKeys.token, token);

  static String? getToken() => _box.read(StorageKeys.token);

  // Save user ID
  static void saveUserId(int id) => _box.write(StorageKeys.userId, id);

  static int? getUserId() => _box.read(StorageKeys.userId);

  static void saveScheduleId(int id) => _box.write(StorageKeys.scheduleId, id);
  static int? getScheduleId() => _box.read(StorageKeys.scheduleId);

  // Clear all storage (useful on logout)
  static void clearAll() => _box.erase();
}
