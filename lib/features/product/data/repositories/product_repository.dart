import '../models/product_model.dart';

abstract class IProductRepository {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel?> getProductById(String id);
  Future<void> addProduct(ProductModel product);
  Future<void> updateProduct(ProductModel product);
  Future<void> deleteProduct(String id);
}

class ProductRepository implements IProductRepository {
  // Penyimpanan in-memory (dapat diganti ke SQLite/Firebase/REST API di kemudian hari)
  final List<ProductModel> _products = [
    ProductModel(
      id: 'prod-001',
      title: 'Desain UI/UX Mobile App Modern',
      category: 'Design',
      description:
          'Menerima pembuatan desain aplikasi Android & iOS menggunakan Figma. Dilengkapi dengan design system, komponen reusable, dan clickable prototype.',
      price: 750000,
      deliveryTimeDays: 4,
      freelancerName: 'Ahmad Fauzi',
      rating: 4.9,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    ProductModel(
      id: 'prod-002',
      title: 'Pembuatan Website Landing Page Responsif',
      category: 'Web Dev',
      description:
          'Jasa pembuatan website landing page profesional untuk UMKM dan portofolio. Cepat, SEO friendly, dan optimal di semua ukuran layar.',
      price: 1200000,
      deliveryTimeDays: 7,
      freelancerName: 'Rian Pratama',
      rating: 5.0,
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
    ),
    ProductModel(
      id: 'prod-003',
      title: 'Optimasi & Bug Fix Flutter Mobile',
      category: 'Mobile Dev',
      description:
          'Bantuan perbaikan error, bug logic, refactoring arsitektur, dan optimasi performa aplikasi Flutter berbasis Dart.',
      price: 500000,
      deliveryTimeDays: 2,
      freelancerName: 'Dina Kusuma',
      rating: 4.8,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  @override
  Future<List<ProductModel>> getProducts() async {
    // Simulasi delay async layaknya fetching API
    await Future.delayed(const Duration(milliseconds: 100));
    return List.unmodifiable(_products);
  }

  @override
  Future<ProductModel?> getProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 50));
    try {
      return _products.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> addProduct(ProductModel product) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _products.insert(0, product);
  }

  @override
  Future<void> updateProduct(ProductModel product) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _products[index] = product;
    }
  }

  @override
  Future<void> deleteProduct(String id) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _products.removeWhere((p) => p.id == id);
  }
}
