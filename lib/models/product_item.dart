class ProductItem {
  final String title;
  final int quantity;
  final String description;
  final bool prescriptionNeeded;
  final int priceRangeStart;
  final int priceRangeEnd;
  final String imgUrl;

  ProductItem({
    required this.title,
    required this.quantity,
    required this.description,
    required this.prescriptionNeeded,
    required this.priceRangeStart,
    required this.priceRangeEnd,
    required this.imgUrl,
  });

  // Sample products for demo/testing
  static List<ProductItem> get sampleProducts => [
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
}