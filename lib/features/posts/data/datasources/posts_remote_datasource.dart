import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_client.dart';
import '../models/post_model.dart';

abstract class PostsRemoteDatasource {
  Future<List<PostModel>> getPosts({required int limit, required int skip});
}

class PostsRemoteDatasourceImpl implements PostsRemoteDatasource {
  final ApiClient _apiClient;

  PostsRemoteDatasourceImpl(this._apiClient);

  @override
  Future<List<PostModel>> getPosts({
    required int limit,
    required int skip,
  }) async {
    final response = await _apiClient.get(
      AppConstants.postsEndpoint,
      queryParams: {
        'limit': limit.toString(),
        'skip': skip.toString(),
      },
    );
    final List<dynamic> posts = response['posts'] as List<dynamic>;
    return posts
        .map((e) => PostModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
