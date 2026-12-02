import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/app_components.dart';
import '../providers/product_provider.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';
import 'product_form_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    final pagePad = Responsive.pagePadding(context, hasFloatingNav: true);

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppHeader(
            title: 'Katalog Jasa',
            subtitle: 'Temukan freelancer terbaik untuk proyekmu',
            actions: [
              AppButton(
                label: 'Tambah',
                icon: const Icon(Icons.add, size: 16, color: AppColors.ink),
                variant: AppButtonVariant.primary,
                isFullWidth: false,
                height: 36,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ProductFormScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(width: 4),
              IconButton(
                onPressed: () => provider.loadProducts(),
                icon: const Icon(Icons.refresh, color: AppColors.ink),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.horizontalPadding(context),
            ),
            child: AppSearchField(
              hint: 'Cari jasa atau keahlian...',
              onChanged: provider.setSearchQuery,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 36,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(
                horizontal: Responsive.horizontalPadding(context),
              ),
              itemCount: provider.categories.length,
              itemBuilder: (context, index) {
                final cat = provider.categories[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: AppSkillTag(
                    label: cat,
                    isSelected: provider.selectedCategory == cat,
                    onTap: () => provider.setCategory(cat),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : provider.products.isEmpty
                ? const AppEmptyState(
                    icon: Icons.storefront_outlined,
                    title: 'Belum Ada Jasa',
                    description:
                        'Coba ubah kata kunci pencarian atau pilih kategori lain.',
                  )
                : RefreshIndicator(
                    onRefresh: provider.loadProducts,
                    child: ListView.builder(
                      padding: pagePad.copyWith(top: 4),
                      itemCount: provider.products.length,
                      itemBuilder: (context, index) {
                        final item = provider.products[index];
                        return ProductCard(
                          product: item,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    ProductDetailScreen(product: item),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
