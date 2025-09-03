import 'package:dio/dio.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_remote_datasource.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource _remoteDataSource;

  PostRepositoryImpl(this._remoteDataSource);

  @override
  Future<Result<List<PostEntity>, Exception>> getPosts() async {
    try {
      final postModels = await _remoteDataSource.getPosts();
      final postEntities = postModels.map((model) => model.toEntity()).toList();
      return Success(postEntities);
    } on DioException catch (e) {
      return Failure(Exception('Failed to load posts: ${e.message}'));
    } catch (e) {
      return Failure(Exception('An unknown error occurred: $e'));
    }
  }
}
