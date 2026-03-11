import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/posts_repository.dart';
import '../datasources/posts_remote_datasource.dart';

class PostsRepositoryImpl implements PostsRepository {
  final PostsRemoteDatasource _datasource;

  PostsRepositoryImpl(this._datasource);

  @override
  Future<List<PostEntity>> getPosts({
    required int limit,
    required int skip,
  }) async {
    return _datasource.getPosts(limit: limit, skip: skip);
  }
}
