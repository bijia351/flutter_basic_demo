import '../entities/post_entity.dart';

abstract class PostRepository {
  /// Fetches a list of posts.
  ///
  /// Throws an exception if the request fails.
  Future<List<PostEntity>> getPosts();
}
