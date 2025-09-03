import 'package:get/get.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/usecases/get_posts_usecase.dart';

class PostsController extends GetxController {
  final GetPostsUseCase _getPostsUseCase;

  PostsController(this._getPostsUseCase);

  // Reactive state variables
  final isLoading = true.obs;
  final RxList<PostEntity> posts = <PostEntity>[].obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    try {
      isLoading(true);
      errorMessage('');
      final result = await _getPostsUseCase();
      posts.assignAll(result);
    } catch (e) {
      errorMessage(e.toString());
    } finally {
      isLoading(false);
    }
  }
}
