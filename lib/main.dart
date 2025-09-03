import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/config/env.dart';
import 'core/di/injector.dart';
import 'core/network/dio_client.dart';
import 'core/routing/app_pages.dart';
import 'core/storage/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 初始化存储服务
  await StorageService.init();

  // 初始化网络配置
  DioClient.init(baseUrl: Env.baseUrl);

  // 初始化依赖注入
  Injector.setup();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Clean Architecture',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    );
  }
}
