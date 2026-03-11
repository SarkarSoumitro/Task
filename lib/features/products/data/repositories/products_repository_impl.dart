import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/products_repository.dart';
import '../datasources/products_remote_datasource.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDatasource _datasource;

  ProductsRepositoryImpl(this._datasource);

  @override
  Future<List<ProductEntity>> getProducts({
    required int limit,
    required int skip,
  }) async {
    return _datasource.getProducts(limit: limit, skip: skip);
  }
}
