import 'package:get/get.dart';
import '../../core/network/api_client.dart';
import '../../core/network/connectivity_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Register global singleton services
    Get.put<ApiClient>(ApiClient(), permanent: true);
    Get.put<ConnectivityService>(ConnectivityService(), permanent: true);
  }
}
