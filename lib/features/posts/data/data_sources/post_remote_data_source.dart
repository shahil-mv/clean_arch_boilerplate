import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/post_model.dart';

part 'post_remote_data_source.g.dart';

abstract class PostRemoteDataSource {
  Future<List<PostModel>> getPosts();
}

@LazySingleton(as: PostRemoteDataSource)
@RestApi()
abstract class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  @factoryMethod
  factory PostRemoteDataSourceImpl(Dio dio) = _PostRemoteDataSourceImpl;

  @override
  @GET('/posts')
  Future<List<PostModel>> getPosts();
}
