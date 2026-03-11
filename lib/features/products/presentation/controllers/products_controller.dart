import 'package:get/get.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/get_products_usecase.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/failures.dart';

enum ProductsStatus { initial, loading, success, error, loadingMore }

class ProductsController extends GetxController {
  final GetProductsUsecase _getProductsUsecase;

  ProductsController(this._getProductsUsecase);

  final status = ProductsStatus.initial.obs;
  final products = <ProductEntity>[].obs;
  final errorMessage = ''.obs;
  final isLoadingMore = false.obs;
  final hasReachedMax = false.obs;

  int _currentSkip = 0;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts({bool refresh = false}) async {
    if (refresh) {
      _currentSkip = 0;
      products.clear();
      hasReachedMax.value = false;
    }

    status.value = ProductsStatus.loading;
    errorMessage.value = '';

    try {
      final result = await _getProductsUsecase(
        limit: AppConstants.pageLimit,
        skip: _currentSkip,
      );

      products.addAll(result);
      _currentSkip += result.length;
      if (result.length < AppConstants.pageLimit) {
        hasReachedMax.value = true;
      }
      status.value = ProductsStatus.success;
    } on NetworkFailure catch (e) {
      errorMessage.value = e.message;
      status.value = ProductsStatus.error;
    } on ServerFailure catch (e) {
      errorMessage.value = e.message;
      status.value = ProductsStatus.error;
    } catch (e) {
      errorMessage.value = 'Something went wrong. Please try again.';
      status.value = ProductsStatus.error;
    }
  }

  Future<void> loadMore() async {
    if (isLoadingMore.value || hasReachedMax.value) return;

    isLoadingMore.value = true;

    try {
      final result = await _getProductsUsecase(
        limit: AppConstants.pageLimit,
        skip: _currentSkip,
      );

      products.addAll(result);
      _currentSkip += result.length;
      if (result.length < AppConstants.pageLimit) {
        hasReachedMax.value = true;
      }
    } on NetworkFailure catch (e) {
      Get.snackbar('Network Error', e.message,
          snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load more products.',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoadingMore.value = false;
    }
  }
}
