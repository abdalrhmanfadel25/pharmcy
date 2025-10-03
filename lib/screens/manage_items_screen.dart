import 'package:flutter/material.dart';
import '../models/product_item.dart';
import '../core/app_theme.dart';

class ManageItemsScreen extends StatefulWidget {
  const ManageItemsScreen({Key? key}) : super(key: key);

  @override
  State<ManageItemsScreen> createState() => _ManageItemsScreenState();
}

class _ManageItemsScreenState extends State<ManageItemsScreen> {
  List<ProductItem> _items = [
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
  ];

  String _title = '';
  String _description = '';
  int _quantity = 1;
  int _discountPercent = 0;
  bool _isEditing = false;
  int? _editingIndex;
  final _formKey = GlobalKey<FormState>();

  void _openItemForm({int? index}) {
    if (index != null) {
      final item = _items[index];
      _title = item.title;
      _description = item.description;
      _quantity = item.quantity;
      _discountPercent = 0;
      _editingIndex = index;
      _isEditing = true;
    } else {
      _title = '';
      _description = '';
      _quantity = 1;
      _discountPercent = 0;
      _editingIndex = null;
      _isEditing = false;
    }
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(_isEditing ? 'Edit Item' : 'Add Item'),
        content: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  initialValue: _title,
                  decoration: const InputDecoration(labelText: 'Item Title'),
                  validator: (v) => v != null && v.trim().isNotEmpty ? null : 'Enter title',
                  onChanged: (v) => _title = v,
                ),
                TextFormField(
                  initialValue: _description,
                  decoration: const InputDecoration(labelText: 'Description'),
                  minLines: 2,
                  maxLines: 4,
                  validator: (v) => v != null && v.trim().isNotEmpty ? null : 'Enter description',
                  onChanged: (v) => _description = v,
                ),
                TextFormField(
                  initialValue: _quantity.toString(),
                  decoration: const InputDecoration(labelText: 'Quantity'),
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    if (v == null) return 'Enter quantity';
                    if (int.tryParse(v) == null || int.parse(v) <= 0) return 'Enter valid quantity';
                    return null;
                  },
                  onChanged: (v) => _quantity = int.tryParse(v) ?? 1,
                ),
                TextFormField(
                  initialValue: _discountPercent.toString(),
                  decoration: const InputDecoration(labelText: 'Discount (%)'),
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    if (v == null) return null;
                    final val = int.tryParse(v);
                    if (val == null || val < 0 || val > 100) return 'Enter 0-100';
                    return null;
                  },
                  onChanged: (v) => _discountPercent = int.tryParse(v) ?? 0,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _formKey.currentState?.reset();
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState?.validate() ?? false) {
                setState(() {
                  if (_isEditing && _editingIndex != null) {
                    _items[_editingIndex!] = ProductItem(
                      title: _title,
                      quantity: _quantity,
                      description: _description,
                      prescriptionNeeded: false,
                      priceRangeStart: 1000,
                      priceRangeEnd: 1200,
                      imgUrl:
                          'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
                    );
                  } else {
                    _items.add(ProductItem(
                      title: _title,
                      quantity: _quantity,
                      description: _description,
                      prescriptionNeeded: false,
                      priceRangeStart: 1000,
                      priceRangeEnd: 1200,
                      imgUrl:
                          'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
                    ));
                  }
                });
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.mainTheme.primaryColor,
              foregroundColor: Colors.white,
            ),
            child: Text(_isEditing ? 'Update' : 'Add'),
          )
        ],
      ),
    );
  }

  void _deleteItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Item removed')));
  }

  @override
  Widget build(BuildContext context) {
    final primary = AppTheme.mainTheme.primaryColor;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Manage Items'),
        backgroundColor: primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _openItemForm(),
            tooltip: 'Add New Item',
          )
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: _items.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final item = _items[index];
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                item.imgUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, size: 40, color: Colors.grey),
              ),
            ),
            title: Text(item.title),
            subtitle: Text(item.description),
            trailing: Wrap(
              spacing: 8,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blueAccent),
                  onPressed: () => _openItemForm(index: index),
                  tooltip: 'Edit',
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: () => _deleteItem(index),
                  tooltip: 'Delete',
                ),
              ],
            ),
          );
        },
      ),
    );
  }}