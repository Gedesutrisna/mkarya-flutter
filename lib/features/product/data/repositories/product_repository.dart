import '../models/product_model.dart';

abstract class IProductRepository {
  Future<List<ProductModel>> getProducts();
  Future<void> addProduct(ProductModel product);
  Future<void> deleteProduct(dynamic id);
}

class ProductRepository implements IProductRepository {
  final List<ProductModel> _products = [
    ProductModel(
      id: 1,
      name: 'Desain UI/UX Mobile App',
      category: 'Design',
      description: 'Layanan desain UI/UX mobile app menggunakan Figma.',
      price: 750000,
      estimatedDays: 4,
      freelancerName: 'Ahmad Fauzi',
      createdAt: DateTime.now(),
    ),
    ProductModel(
      id: 2,
      name: 'Pembuatan Landing Page',
      category: 'Web Dev',
      description: 'Website landing page responsif.',
      price: 1200000,
      estimatedDays: 7,
      freelancerName: 'Rian Pratama',
      createdAt: DateTime.now(),
    ),
  ];

  @override
  Future<List<ProductModel>> getProducts() async {
    return List.unmodifiable(_products);
  }

  @override
  Future<void> addProduct(ProductModel product) async {
    _products.insert(0, product);
  }

  @override
  Future<void> deleteProduct(dynamic id) async {
    _products.removeWhere((p) => p.id == id);
  }
}
