import 'package:flutter/material.dart';
import '../models/product_item.dart';

class ProductListItem extends StatelessWidget {
  final ProductItem product;
  final VoidCallback? onAddToCart;

  const ProductListItem({
    Key? key,
    required this.product,
    this.onAddToCart,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            product.imgUrl,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.broken_image, size: 40, color: Colors.grey),
          ),
        ),
        title: Text(product.title),
        subtitle: Text(product.description),
        trailing: SizedBox(
          width: 80,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
            ),
            onPressed: onAddToCart,
            child: const Text('Add', style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}