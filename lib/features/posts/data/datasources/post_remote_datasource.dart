import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/post_model.dart';

part 'post_remote_datasource.g.dart';

@RestApi()
abstract class PostRemoteDataSource {
  factory PostRemoteDataSource(Dio dio, {String baseUrl}) = _PostRemoteDataSource;

  @GET('/posts')
  Future<List<PostModel>> getPosts();
}
