import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String productNameArabic;
  final double productPrice;
  final String imgUrl;
  final Color accentColor;

  const ProductCard({
    Key? key,
    required this.productNameArabic,
    required this.productPrice,
    required this.imgUrl,
    required this.accentColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final priceTextStyle = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 16,
      color: Colors.green[700],
    );

    return SizedBox(
      width: 160,
      child: Card(
        elevation: 5,
        shadowColor: accentColor.withOpacity(0.3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.only(left: 12, right: 8, top: 8, bottom: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      imgUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image, size: 48, color: Colors.grey),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                productNameArabic,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
              ),
              const SizedBox(height: 2),
              Text(
                '${productPrice.toStringAsFixed(0)} جم',
                style: priceTextStyle,
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: IconButton(
                  icon: const Icon(Icons.star_border, size: 22),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Favorite toggled')),
                    );
                  },
                  color: Colors.grey[700],
                  tooltip: 'Favorite',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }}