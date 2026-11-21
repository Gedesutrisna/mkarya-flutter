import 'package:flutter/foundation.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';

class ProductProvider extends ChangeNotifier {
  final IProductRepository _repository;

  ProductProvider({required IProductRepository repository})
    : _repository = repository {
    loadProducts();
  }

  List<ProductModel> _products = [];
  bool _isLoading = false;
  String _selectedCategory = 'Semua';

  List<ProductModel> get products {
    if (_selectedCategory == 'Semua') return _products;
    return _products.where((p) => p.category == _selectedCategory).toList();
  }

  List<String> get categories => [
    'Semua',
    'Design',
    'Web Dev',
    'Mobile Dev',
    'Writing',
    'Marketing',
  ];
  bool get isLoading => _isLoading;
  String get selectedCategory => _selectedCategory;

  Future<void> loadProducts() async {
    _isLoading = true;
    notifyListeners();
    _products = await _repository.getProducts();
    _isLoading = false;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  Future<bool> addProduct(ProductModel product) async {
    await _repository.addProduct(product);
    await loadProducts();
    return true;
  }
}
