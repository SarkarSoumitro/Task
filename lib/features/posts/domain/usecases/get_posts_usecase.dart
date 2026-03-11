import '../entities/post_entity.dart';
import '../repositories/posts_repository.dart';

class GetPostsUsecase {
  final PostsRepository _repository;

  GetPostsUsecase(this._repository);

  Future<List<PostEntity>> call({required int limit, required int skip}) {
    return _repository.getPosts(limit: limit, skip: skip);
  }
}
