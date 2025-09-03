import 'package:get/get.dart';
import '../../../../core/routing/app_pages.dart';

class HomeController extends GetxController {
  void navigateToPosts() {
    Get.toNamed(Routes.POSTS);
  }

  void navigateToSettings() {
    Get.toNamed(Routes.SETTINGS);
  }

  void navigateToTodos() {
    Get.toNamed(Routes.TODOS);
  }
}
