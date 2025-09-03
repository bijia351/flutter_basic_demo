import 'package:hive_flutter/hive_flutter.dart';

class StorageService {
  // 私有构造函数
  StorageService._();

  static final StorageService _instance = StorageService._();
  static StorageService get instance => _instance;

  late final Box _settingsBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    // 打开一个名为 'settings' 的盒子
    _instance._settingsBox = await Hive.openBox('settings');
  }

  // 通用的写入方法
  Future<void> set<T>(String key, T value) {
    return _settingsBox.put(key, value);
  }

  // 通用的读取方法
  T? get<T>(String key, {T? defaultValue}) {
    return _settingsBox.get(key, defaultValue: defaultValue);
  }

  // 通用的删除方法
  Future<void> delete(String key) {
    return _settingsBox.delete(key);
  }
}
