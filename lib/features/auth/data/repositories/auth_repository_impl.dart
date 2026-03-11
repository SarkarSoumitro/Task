import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/storage_service.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _remoteDatasource;

  AuthRepositoryImpl(this._remoteDatasource);

  @override
  Future<UserEntity> login(String username, String password) async {
    final user = await _remoteDatasource.login(username, password);
    // Cache user data
    await StorageService.setJson(AppConstants.userKey, user.toJson());
    await StorageService.setString(AppConstants.tokenKey, user.token);
    await StorageService.setBool(AppConstants.isLoggedInKey, true);
    return user;
  }

  @override
  Future<void> logout() async {
    await StorageService.remove(AppConstants.userKey);
    await StorageService.remove(AppConstants.tokenKey);
    await StorageService.setBool(AppConstants.isLoggedInKey, false);
  }

  @override
  UserEntity? getCachedUser() {
    final json = StorageService.getJson(AppConstants.userKey);
    if (json == null) return null;
    return UserModel.fromJson(json);
  }
}
