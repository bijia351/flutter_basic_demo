import 'package:get/get.dart';
import '../../features/home/presentation/bindings/home_binding.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/posts/presentation/bindings/posts_binding.dart';
import '../../features/posts/presentation/pages/posts_page.dart';
import '../../features/settings/presentation/bindings/settings_binding.dart';
import '../../features/settings/presentation/pages/settings_page.dart';

part 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.POSTS,
      page: () => const PostsPage(),
      binding: PostsBinding(),
    ),
    GetPage(
      name: _Paths.SETTINGS,
      page: () => const SettingsPage(),
      binding: SettingsBinding(),
    ),
  ];
}
