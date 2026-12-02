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
  String _searchQuery = '';

  List<ProductModel> get products {
    return _products.where((p) {
      final matchesCategory =
          _selectedCategory == 'Semua' || p.category == _selectedCategory;
      final q = _searchQuery.trim().toLowerCase();
      final matchesQuery =
          q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.description.toLowerCase().contains(q) ||
          p.freelancerName.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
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
  String get searchQuery => _searchQuery;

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

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<bool> addProduct(ProductModel product) async {
    await _repository.addProduct(product);
    await loadProducts();
    return true;
  }
}
