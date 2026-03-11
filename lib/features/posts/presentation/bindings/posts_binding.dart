import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/posts_remote_datasource.dart';
import '../../data/repositories/posts_repository_impl.dart';
import '../../domain/usecases/get_posts_usecase.dart';
import '../controllers/posts_controller.dart';

class PostsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiClient>(() => ApiClient(), fenix: true);
    Get.lazyPut<PostsRemoteDatasourceImpl>(
      () => PostsRemoteDatasourceImpl(Get.find<ApiClient>()),
    );
    Get.lazyPut<PostsRepositoryImpl>(
      () => PostsRepositoryImpl(Get.find<PostsRemoteDatasourceImpl>()),
    );
    Get.lazyPut<GetPostsUsecase>(
      () => GetPostsUsecase(Get.find<PostsRepositoryImpl>()),
    );
    Get.put<PostsController>(
      PostsController(Get.find<GetPostsUsecase>()),
    );
  }
}
