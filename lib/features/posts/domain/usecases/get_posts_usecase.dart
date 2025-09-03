import '../../../../core/utils/result.dart';
import '../entities/post_entity.dart';
import '../repositories/post_repository.dart';

class GetPostsUseCase {
  final PostRepository _repository;

  GetPostsUseCase(this._repository);

  Future<Result<List<PostEntity>, Exception>> call() async {
    // In a real app, you might have more complex business logic here.
    // For example, fetching from cache first, then network if cache is empty,
    // or combining data from multiple sources.
    return await _repository.getPosts();
  }
}
