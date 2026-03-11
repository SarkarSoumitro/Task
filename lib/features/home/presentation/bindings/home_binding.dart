import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../auth/data/datasources/auth_remote_datasource.dart';
import '../../../auth/data/repositories/auth_repository_impl.dart';
import '../../../auth/domain/usecases/login_usecase.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../products/data/datasources/products_remote_datasource.dart';
import '../../../products/data/repositories/products_repository_impl.dart';
import '../../../products/domain/usecases/get_products_usecase.dart';
import '../../../products/presentation/controllers/products_controller.dart';
import '../../../posts/data/datasources/posts_remote_datasource.dart';
import '../../../posts/data/repositories/posts_repository_impl.dart';
import '../../../posts/domain/usecases/get_posts_usecase.dart';
import '../../../posts/presentation/controllers/posts_controller.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Ensure ApiClient is available
    if (!Get.isRegistered<ApiClient>()) {
      Get.put<ApiClient>(ApiClient(), permanent: true);
    }

    // Auth — guard against double registration (may already be permanent from AuthBinding)
    if (!Get.isRegistered<AuthRemoteDatasourceImpl>()) {
      Get.lazyPut<AuthRemoteDatasourceImpl>(
        () => AuthRemoteDatasourceImpl(Get.find<ApiClient>()),
      );
    }
    if (!Get.isRegistered<AuthRepositoryImpl>()) {
      Get.lazyPut<AuthRepositoryImpl>(
        () => AuthRepositoryImpl(Get.find<AuthRemoteDatasourceImpl>()),
      );
    }
    if (!Get.isRegistered<LoginUsecase>()) {
      Get.lazyPut<LoginUsecase>(
        () => LoginUsecase(Get.find<AuthRepositoryImpl>()),
      );
    }
    if (!Get.isRegistered<AuthController>()) {
      Get.put<AuthController>(
        AuthController(
          loginUsecase: Get.find<LoginUsecase>(),
          authRepository: Get.find<AuthRepositoryImpl>(),
        ),
        permanent: true,
      );
    }

    // Products
    Get.lazyPut<ProductsRemoteDatasourceImpl>(
      () => ProductsRemoteDatasourceImpl(Get.find<ApiClient>()),
    );
    Get.lazyPut<ProductsRepositoryImpl>(
      () => ProductsRepositoryImpl(Get.find<ProductsRemoteDatasourceImpl>()),
    );
    Get.lazyPut<GetProductsUsecase>(
      () => GetProductsUsecase(Get.find<ProductsRepositoryImpl>()),
    );
    Get.put<ProductsController>(
      ProductsController(Get.find<GetProductsUsecase>()),
    );

    // Posts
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

    // Settings
    Get.put<SettingsController>(SettingsController());

    // Home
    Get.put<HomeController>(HomeController());
  }
}
