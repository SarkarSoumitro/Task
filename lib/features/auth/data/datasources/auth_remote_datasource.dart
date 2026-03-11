import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDatasource {
  Future<UserModel> login(String username, String password);
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final ApiClient _apiClient;

  AuthRemoteDatasourceImpl(this._apiClient);

  @override
  Future<UserModel> login(String username, String password) async {
    final response = await _apiClient.post(
      AppConstants.loginEndpoint,
      body: {
        'username': username,
        'password': password,
        'expiresInMins': 30,
      },
    );
    return UserModel.fromJson(response);
  }
}
