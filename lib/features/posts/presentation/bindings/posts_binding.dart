import 'package:get/get.dart';
import '../../domain/repositories/post_repository.dart';
import '../../domain/usecases/get_posts_usecase.dart';
import '../controllers/posts_controller.dart';

class PostsBinding extends Bindings {
  @override
  void dependencies() {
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
