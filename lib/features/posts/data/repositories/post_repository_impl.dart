import 'package:dio/dio.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_remote_datasource.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource _remoteDataSource;

  PostRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<PostEntity>> getPosts() async {
    try {
      final postModels = await _remoteDataSource.getPosts();
      final postEntities = postModels.map((model) => model.toEntity()).toList();
      return postEntities;
    } on DioException catch (e) {
      // Handle Dio-specific errors (e.g., network issues, 404, 500)
      // You can create custom exception classes for better error handling.
      throw Exception('Failed to load posts: ${e.message}');
    } catch (e) {
      // Handle other potential errors
      throw Exception('An unknown error occurred: $e');
    }
  }
}
