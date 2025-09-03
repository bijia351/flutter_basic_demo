part of 'app_pages.dart';

abstract class Routes {
  static const HOME = _Paths.HOME;
  static const POSTS = _Paths.POSTS;
  static const SETTINGS = _Paths.SETTINGS;
}

abstract class _Paths {
  static const HOME = '/home';
  static const POSTS = '/posts';
  static const SETTINGS = '/settings';
}
