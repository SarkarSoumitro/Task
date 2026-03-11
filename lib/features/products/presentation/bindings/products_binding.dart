import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/products_remote_datasource.dart';
import '../../data/repositories/products_repository_impl.dart';
import '../../domain/usecases/get_products_usecase.dart';
import '../controllers/products_controller.dart';

class ProductsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiClient>(() => ApiClient(), fenix: true);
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
  }
}
