import 'package:flutter/material.dart';
import 'package:mkarya/core/utils/formatters.dart';
import 'package:mkarya/core/widgets/custom_button.dart';
import 'package:mkarya/features/booking/presentation/screens/create_booking_screen.dart';
import 'package:mkarya/features/product/data/models/product_model.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              '${product.category} • ${product.freelancerName}',
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Text(product.description),
            const SizedBox(height: 16),
            Text(
              Formatters.currency(product.price),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),
            const Spacer(),
            CustomButton(
              label: 'Booking Jasa',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CreateBookingScreen(product: product),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
