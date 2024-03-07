import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/persistance/remote/products/products_remote_repository.dart';
import 'package:homeasier/src/infrastructure/image_picker/dtos/image_picked.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_products_remote_repository.g.dart';

abstract class IProductsRemoteRepository {
  Future<List<Product>> fetchProducts(String listId);
  Future<String> setProduct(Product product);
  Future<void> updateProduct(Product product);
  Future<void> deleteProduct(Product product);
  Future<String> setPhoto(String listId, Product product, ImagePicked image);
  Future<void> deletePhoto();
}

@Riverpod(keepAlive: true)
IProductsRemoteRepository productsRemoteRepository(
    ProductsRemoteRepositoryRef ref) {
  return ProductsRemoteRepository(ref);
}
