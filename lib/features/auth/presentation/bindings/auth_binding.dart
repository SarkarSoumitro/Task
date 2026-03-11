import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/usecases/login_usecase.dart';
import '../controllers/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiClient>(() => ApiClient(), fenix: true);
    Get.lazyPut<AuthRemoteDatasourceImpl>(
      () => AuthRemoteDatasourceImpl(Get.find<ApiClient>()),
    );
    Get.lazyPut<AuthRepositoryImpl>(
      () => AuthRepositoryImpl(Get.find<AuthRemoteDatasourceImpl>()),
    );
    Get.lazyPut<LoginUsecase>(
      () => LoginUsecase(Get.find<AuthRepositoryImpl>()),
    );
    Get.lazyPut<AuthController>(
      () => AuthController(
        loginUsecase: Get.find<LoginUsecase>(),
        authRepository: Get.find<AuthRepositoryImpl>(),
      ),
    );
  }
}
