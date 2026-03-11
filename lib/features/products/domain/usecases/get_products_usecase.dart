import '../entities/product_entity.dart';
import '../repositories/products_repository.dart';

class GetProductsUsecase {
  final ProductsRepository _repository;

  GetProductsUsecase(this._repository);

  Future<List<ProductEntity>> call({required int limit, required int skip}) {
    return _repository.getProducts(limit: limit, skip: skip);
  }
}
