class Product {
  final String id;
  final String name;
  final double originalPrice;
  final double currentPrice;
  final int discount;
  final String image;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.originalPrice,
    required this.currentPrice,
    required this.discount,
    required this.image,
    required this.category,
  });
}

class Category {
  final String name;
  final String icon;
  final bool isSelected;

  Category({required this.name, required this.icon, this.isSelected = false});
}
