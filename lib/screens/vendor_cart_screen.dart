import 'package:flutter/material.dart';
import '../models/product_item.dart'; // if you use ProductItem here
import '../main.dart'; // if you rely on UserRole from main.dart (better: move UserRole to a shared model)

class VendorCartScreen extends StatefulWidget {
  final Color primaryColor;
  final Color accentColor;
  final Color scaffoldColor;
  final UserRole? userRole;

  const VendorCartScreen({
    super.key,
    required this.primaryColor,
    required this.accentColor,
    required this.scaffoldColor,
    this.userRole,
  });

  @override
  State<VendorCartScreen> createState() => _VendorCartScreenState();
}

class _VendorCartScreenState extends State<VendorCartScreen> {
  late List<ProductItem> _cartItems;

  @override
  void initState() {
    super.initState();
    // Start with some items, adjust based on user role if needed
    // Replace with your actual product list source, e.g. ProductItem.sampleProducts
    _cartItems = List<ProductItem>.from(ProductItem.sampleProducts);
  }

  void _removeItem(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Item removed from cart')));
  }

  void _modifyItem(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Modify feature coming soon for ${_cartItems[index].title}')));
  }

  void _addItem() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Add Item screen coming soon')));
  }

  @override
  Widget build(BuildContext context) {
    final primary = widget.primaryColor;
    final scaffold = widget.scaffoldColor;

    return Scaffold(
      backgroundColor: scaffold,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: primary,
        foregroundColor: Colors.white,
        title: Text(widget.userRole == UserRole.vendor ? 'Vendor Cart' : 'Your Cart'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          children: [
            Expanded(
              child: _cartItems.isEmpty
                  ? Center(
                      child: Text(
                      'No items in cart',
                      style: TextStyle(color: Colors.grey[600]),
                    ))
                  : ListView.separated(
                      physics: const BouncingScrollPhysics(),
                      itemCount: _cartItems.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final product = _cartItems[index];
                        return Card(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          elevation: 1,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: Image.network(product.imgUrl,
                                      width: 70,
                                      height: 70,
                                      fit: BoxFit.contain,
                                      errorBuilder: (context, error, stackTrace) => Icon(
                                            Icons.broken_image,
                                            size: 40,
                                            color: Colors.grey[400],
                                          )),
                                ),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${product.title} × ${product.quantity} шт',
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        product.description,
                                        style: TextStyle(color: Colors.grey[700], fontSize: 13),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 7),
                                      Row(
                                        children: [
                                          Text(
                                            product.prescriptionNeeded ? 'с рецептом' : 'без рецепта',
                                            style: TextStyle(
                                                color: product.prescriptionNeeded ? Colors.red : Colors.green,
                                                fontWeight: FontWeight.w600),
                                          ),
                                          const SizedBox(width: 8),
                                          OutlinedButton.icon(
                                            onPressed: () {
                                              // TODO: Show instruction details
                                              showDialog(
                                                  context: context,
                                                  builder: (_) => AlertDialog(
                                                        title: const Text("Инструкция"),
                                                        content: Text('Инструкция по применению:\n${product.description}'),
                                                        actions: [
                                                          TextButton(
                                                            onPressed: () => Navigator.pop(context),
                                                            child: const Text('Close'),
                                                          )
                                                        ],
                                                      ));
                                            },
                                            icon: Icon(Icons.info_outline, color: widget.accentColor, size: 18),
                                            label: Text(
                                              'Инструкция',
                                              style: TextStyle(color: widget.accentColor, fontWeight: FontWeight.w600),
                                            ),
                                            style: OutlinedButton.styleFrom(
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                                              side: BorderSide(color: widget.accentColor),
                                              visualDensity: VisualDensity.compact,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        '${product.priceRangeStart} — ${product.priceRangeEnd} ₸',
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(height: 10),
                                      Row(children: [
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.red[300],
                                            foregroundColor: Colors.white,
                                            minimumSize: const Size(80, 35),
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                          ),
                                          onPressed: () => _removeItem(index),
                                          child: const Text('remove', style: TextStyle(color: Colors.white)),
                                        ),
                                        const SizedBox(width: 16),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: primary,
                                            foregroundColor: Colors.white,
                                            minimumSize: const Size(80, 35),
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                          ),
                                          onPressed: () => _modifyItem(index),
                                          child: const Text('modify', style: TextStyle(color: Colors.white)),
                                        )
                                      ])
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addItem,
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('add item', style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}