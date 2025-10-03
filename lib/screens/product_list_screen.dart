import 'package:flutter/material.dart';
import '../models/product_item.dart';
import '../core/app_theme.dart';
import '../widgets/product_card.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({Key? key}) : super(key: key);

  static final List<ProductItem> productsSample = [
    ProductItem(
      title: 'Paracetamol 500mg',
      quantity: 10,
      description: 'Pain reliever and fever reducer.',
      prescriptionNeeded: false,
      priceRangeStart: 50,
      priceRangeEnd: 70,
      imgUrl: 'https://images.unsplash.com/photo-1582719478186-1b0b4c9b5b9e?auto=format&fit=crop&w=400&q=80',
    ),
    ProductItem(
      title: 'Vitamin C Tablets',
      quantity: 20,
      description: 'Immune support tablets.',
      prescriptionNeeded: false,
      priceRangeStart: 120,
      priceRangeEnd: 150,
      imgUrl: 'https://images.unsplash.com/photo-1580281657521-4f3d6d6b7f6b?auto=format&fit=crop&w=400&q=80',
    ),
    ProductItem(
      title: 'Cough Syrup',
      quantity: 5,
      description: 'Soothes sore throat and suppresses cough.',
      prescriptionNeeded: false,
      priceRangeStart: 200,
      priceRangeEnd: 250,
      imgUrl: 'https://images.unsplash.com/photo-1582719478175-6f1f3c9a2b9d?auto=format&fit=crop&w=400&q=80',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final primary = AppTheme.mainTheme.primaryColor;
    final scaffold = AppTheme.mainTheme.scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: scaffold,
      appBar: AppBar(
        title: const Text('Products'),
        backgroundColor: primary,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 220,
            child: ListView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              children: [
                const SizedBox(width: 2),
                ...List.generate(
                  6,
                  (index) => Padding(
                    padding: EdgeInsets.only(right: index == 5 ? 24 : 16),
                    child: ProductCard(
                      productNameArabic: index.isEven
                          ? 'كريم إزالة الرؤوس السوداء'
                          : 'كريم إزالة الرؤوس البيضاء',
                      productPrice: 150,
                      imgUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
                      accentColor: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              itemCount: productsSample.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final item = productsSample[index];
                return Card(
                  elevation: 1,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            item.imgUrl,
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.broken_image, size: 40, color: Colors.grey),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                              Text(item.description, style: const TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 80,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                            ),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text('${item.title} added to cart'),
                                backgroundColor: primary,
                              ));
                            },
                            child: const Text('Add', style: TextStyle(color: Colors.white)),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}