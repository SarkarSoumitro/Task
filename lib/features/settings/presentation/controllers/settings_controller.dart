import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../features/auth/presentation/controllers/auth_controller.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/storage_service.dart';

class SettingsController extends GetxController {
  final isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    final saved = StorageService.getBool(AppConstants.themeModeKey);
    if (saved != null) isDarkMode.value = saved;
  }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    StorageService.setBool(AppConstants.themeModeKey, isDarkMode.value);
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  void logout() => Get.find<AuthController>().logout();
}
