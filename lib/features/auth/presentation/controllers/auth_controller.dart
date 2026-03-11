import 'package:get/get.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../../core/errors/failures.dart';
import '../../../../app/routes/app_routes.dart';

class AuthController extends GetxController {
  final LoginUsecase _loginUsecase;
  final AuthRepository _authRepository;

  AuthController({
    required LoginUsecase loginUsecase,
    required AuthRepository authRepository,
  })  : _loginUsecase = loginUsecase,
        _authRepository = authRepository;

  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final currentUser = Rxn<UserEntity>();

  @override
  void onInit() {
    super.onInit();
    // Only load the cached user into memory — routing is handled by main.dart initialRoute
    _loadCachedUser();
  }

  void _loadCachedUser() {
    final user = _authRepository.getCachedUser();
    if (user != null) {
      currentUser.value = user;
    }
  }

  Future<void> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      errorMessage.value = 'Please enter both username and password.';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final user = await _loginUsecase(username, password);
      currentUser.value = user;
      Get.offAllNamed(AppRoutes.home);
    } on NetworkFailure catch (e) {
      errorMessage.value = e.message;
    } on AuthFailure catch (e) {
      errorMessage.value = e.message;
    } on ServerFailure catch (e) {
      errorMessage.value = e.message;
    } catch (e) {
      errorMessage.value = 'Something went wrong. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _authRepository.logout();
    currentUser.value = null;
    Get.offAllNamed(AppRoutes.login);
  }
}
