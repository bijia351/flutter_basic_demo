import 'package:get/get.dart';
import '../../../../core/storage/storage_service.dart';

class SettingsController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();

  static const _darkModeKey = 'isDarkMode';

  final isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    // 从存储中加载初始值
    isDarkMode.value = _storageService.get<bool>(_darkModeKey, defaultValue: false)!;
  }

  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    // 将新值保存到存储中
    _storageService.set<bool>(_darkModeKey, value);
    
    // 可以在这里添加切换主题的逻辑
    // Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }
}
