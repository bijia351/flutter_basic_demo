import 'package:get/get.dart';
import '../network/dio_client.dart';
import '../storage/storage_service.dart';
import '../../features/posts/data/datasources/post_remote_datasource.dart';
import '../../features/posts/data/repositories/post_repository_impl.dart';
import '../../features/posts/domain/repositories/post_repository.dart';

class Injector {
  static void setup() {
    // Core services
    Get.lazyPut<StorageService>(() => StorageService.instance, fenix: true);

    // Data sources
    Get.lazyPut<PostRemoteDataSource>(
      () => PostRemoteDataSource(DioClient.instance),
      fenix: true, // Use fenix to re-create the instance if it's ever removed.
    );

    // Repositories
    Get.lazyPut<PostRepository>(
      () => PostRepositoryImpl(Get.find<PostRemoteDataSource>()),
      fenix: true,
    );
  }
}
