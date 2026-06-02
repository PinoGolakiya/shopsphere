import '../datasource/product_local_datasource.dart';
import '../datasource/product_remote_datasource.dart';
import '../models/product_model.dart';

class ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  final ProductLocalDataSource localDataSource;

  ProductRepository({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  Future<List<ProductModel>> getProducts({
    required int limit,
    required int skip,
  }) async {
    try {
      final response = await remoteDataSource.getProducts(
        limit: limit,
        skip: skip,
      );

      await localDataSource.cacheProducts(response.products);

      return response.products;
    } catch (_) {
      return await localDataSource.getCachedProducts();
    }
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    final response = await remoteDataSource.searchProducts(query);

    return response.products;
  }
}
