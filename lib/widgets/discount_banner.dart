import 'package:flutter/material.dart';

class DiscountBanner extends StatelessWidget {
  final Color accentColor;
  const DiscountBanner({Key? key, required this.accentColor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: accentColor.withOpacity(0.3),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                'https://images.unsplash.com/photo-1515378791036-0648a3ef77b2?auto=format&fit=crop&w=400&q=80',
                fit: BoxFit.cover,
                colorBlendMode: BlendMode.multiply,
                color: accentColor.withOpacity(0.5),
                filterQuality: FilterQuality.high,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, size: 48, color: Colors.grey),
              ),
            ),
            Positioned(
              left: 20,
              top: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    '30-50% Discount',
                    style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 22),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '18-20 Sep',
                    style: TextStyle(color: Colors.black54, fontSize: 14),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'order now',
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
    }
  }