import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/product_response_model.dart';

class ProductRemoteDataSource {
  final DioClient dioClient;

  ProductRemoteDataSource({required this.dioClient});

  Future<ProductResponseModel> getProducts({
    required int limit,
    required int skip,
  }) async {
    final response = await dioClient.dio.get(
      ApiEndpoints.products,
      queryParameters: {'limit': limit, 'skip': skip},
    );

    return ProductResponseModel.fromJson(response.data);
  }

  Future<ProductResponseModel> searchProducts(String query) async {
    final response = await dioClient.dio.get(
      ApiEndpoints.searchProducts,
      queryParameters: {'q': query},
    );

    return ProductResponseModel.fromJson(response.data);
  }
}
