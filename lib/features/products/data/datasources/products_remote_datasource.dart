import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_client.dart';
import '../models/product_model.dart';

abstract class ProductsRemoteDatasource {
  Future<List<ProductModel>> getProducts({required int limit, required int skip});
}

class ProductsRemoteDatasourceImpl implements ProductsRemoteDatasource {
  final ApiClient _apiClient;

  ProductsRemoteDatasourceImpl(this._apiClient);

  @override
  Future<List<ProductModel>> getProducts({
    required int limit,
    required int skip,
  }) async {
    final response = await _apiClient.get(
      AppConstants.productsEndpoint,
      queryParams: {
        'limit': limit.toString(),
        'skip': skip.toString(),
      },
    );
    final List<dynamic> products = response['products'] as List<dynamic>;
    return products
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
