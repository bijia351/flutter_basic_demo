import 'package:get/get.dart';
import '../../../../core/utils/result.dart';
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
    isLoading(true);
    errorMessage('');

    final result = await _getPostsUseCase();

    switch (result) {
      case Success(value: final postList):
        posts.assignAll(postList);
      case Failure(exception: final e):
        errorMessage(e.toString());
    }

    isLoading(false);
  }
}
