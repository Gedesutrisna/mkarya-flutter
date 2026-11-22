import 'package:flutter_test/flutter_test.dart';
import 'package:mkarya/features/product/data/models/product_model.dart';
import 'package:mkarya/features/product/data/repositories/product_repository.dart';
import 'package:mkarya/features/product/presentation/providers/product_provider.dart';

void main() {
  group('Product Feature Tests', () {
    late ProductRepository repository;

    setUp(() {
      repository = ProductRepository();
    });

    test('Harus memuat daftar produk awal dari repository', () async {
      final products = await repository.getProducts();
      expect(products.isNotEmpty, true);
      expect(products.first.title.isNotEmpty, true);
    });

    test('Harus bisa menambahkan produk baru (Input Product)', () async {
      final newProduct = ProductModel(
        id: 'prod-test-01',
        title: 'Jasa Konsultasi UI/UX',
        category: 'Design',
        description: 'Konsultasi desain aplikasi mobile dan web.',
        price: 300000,
        deliveryTimeDays: 1,
        freelancerName: 'Tester',
        createdAt: DateTime.now(),
      );

      await repository.addProduct(newProduct);
      final products = await repository.getProducts();

      expect(products.any((p) => p.id == 'prod-test-01'), true);
      expect(products.first.id, 'prod-test-01');
    });

    test(
      'ProductProvider harus memfilter produk berdasarkan kategori',
      () async {
        final provider = ProductProvider(repository: repository);
        await provider.loadProducts();

        provider.setCategory('Design');
        final filtered = provider.products;
        for (final item in filtered) {
          expect(item.category.toLowerCase(), 'design');
        }
      },
    );
  });
}
