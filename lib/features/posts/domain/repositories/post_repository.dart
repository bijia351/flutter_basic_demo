import '../../../../core/utils/result.dart';
import '../entities/post_entity.dart';

abstract class PostRepository {
  /// Fetches a list of posts.
  Future<Result<List<PostEntity>, Exception>> getPosts();
}
