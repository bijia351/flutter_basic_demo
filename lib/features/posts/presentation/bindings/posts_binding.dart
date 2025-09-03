import 'package:get/get.dart';
import '../../../../core/network/dio_client.dart';
import '../../data/datasources/post_remote_datasource.dart';
import '../../data/repositories/post_repository_impl.dart';
import '../../domain/repositories/post_repository.dart';
import '../../domain/usecases/get_posts_usecase.dart';
import '../controllers/posts_controller.dart';

class PostsBinding extends Bindings {
  @override
  void dependencies() {
    // Data sources
    // Register as lazy singleton, so it's only created when needed.
    Get.lazyPut<PostRemoteDataSource>(
      () => PostRemoteDataSource(DioClient.instance),
    );

    // Repositories
    Get.lazyPut<PostRepository>(
      () => PostRepositoryImpl(Get.find<PostRemoteDataSource>()),
    );

    // Use cases
    Get.lazyPut<GetPostsUseCase>(
      () => GetPostsUseCase(Get.find<PostRepository>()),
    );

    // Controllers
    Get.lazyPut<PostsController>(
      () => PostsController(Get.find<GetPostsUseCase>()),
    );
  }
}
