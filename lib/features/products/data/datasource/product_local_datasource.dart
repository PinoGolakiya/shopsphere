import 'package:hive/hive.dart';
import '../../../../core/services/hive_service.dart';
import '../models/product_model.dart';

class ProductLocalDataSource {
  final Box box = Hive.box(HiveService.productBox);

  /// Save products locally
  Future<void> cacheProducts(List<ProductModel> products) async {
    final jsonList = products.map((e) => e.toJson()).toList();
    await box.put('cached_products', jsonList);
  }

  /// Get cached products
  Future<List<ProductModel>> getCachedProducts() async {
    final data = box.get('cached_products', defaultValue: []);

    return (data as List)
        .map((e) => ProductModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// Clear cache (optional)
  Future<void> clearCache() async {
    await box.delete('cached_products');
  }
}