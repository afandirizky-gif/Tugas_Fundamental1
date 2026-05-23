import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  bool isGridView = true;
  String selectedCategory = 'Semua';

  final List<Category> categories = [
    Category(name: 'Semua', icon: '🛍️'),
    Category(name: 'Kaos', icon: '👕'),
    Category(name: 'Sepatu', icon: '👟'),
    Category(name: 'Tas', icon: '👜'),
    Category(name: 'Gaun', icon: '👗'),
    Category(name: 'Jam', icon: '⌚'),
  ];

  List<Product> get _filteredProducts {
    if (selectedCategory == 'Semua') {
      return products;
    }
    return products
        .where((product) => product.category == selectedCategory)
        .toList();
  }

  final List<Product> products = [
    Product(
      id: '1',
      name: 'Sepatu Sneakers Mint',
      originalPrice: 250.0,
      currentPrice: 212.5,
      discount: 15,
      image: 'assets/images/products/sepatu.jpg',
      category: 'Sepatu',
    ),
    Product(
      id: '2',
      name: 'Kaos Kasual Abu-abu',
      originalPrice: 120.0,
      currentPrice: 96.0,
      discount: 20,
      image: 'assets/images/products/baju kaos.jpg',
      category: 'Kaos',
    ),
    Product(
      id: '3',
      name: 'Tas Selempang Kulit',
      originalPrice: 180.0,
      currentPrice: 153.0,
      discount: 15,
      image: 'assets/images/products/tas.jpg',
      category: 'Tas',
    ),
    Product(
      id: '4',
      name: 'Gaun Malam Cantik',
      originalPrice: 250.0,
      currentPrice: 212.5,
      discount: 15,
      image: 'assets/images/products/gaun.jpg',
      category: 'Gaun',
    ),
    Product(
      id: '5',
      name: 'Jam Tangan Sport',
      originalPrice: 120.0,
      currentPrice: 99.0,
      discount: 18,
      image: 'assets/images/products/jam tangan.jpg',
      category: 'Jam',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Produk",
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(Icons.more_vert, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Cari produk...",
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: Colors.grey),
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Kategori dengan scroll horizontal
              SizedBox(
                height: 75,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategory = categories[index].name;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 12),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color:
                                    selectedCategory == categories[index].name
                                    ? Colors.red.withOpacity(0.3)
                                    : Colors.red.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(14),
                                border:
                                    selectedCategory == categories[index].name
                                    ? Border.all(color: Colors.red, width: 2)
                                    : null,
                              ),
                              child: Text(
                                categories[index].icon,
                                style: const TextStyle(fontSize: 20),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              categories[index].name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Header dengan jumlah produk dan toggle view
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_filteredProducts.length} Produk',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Berdasarkan filter Anda',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isGridView = false;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            color: !isGridView
                                ? Colors.grey[300]
                                : Colors.transparent,
                            child: const Icon(Icons.menu, size: 20),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isGridView = true;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            color: isGridView
                                ? Colors.grey[300]
                                : Colors.transparent,
                            child: const Icon(Icons.dashboard, size: 20),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Grid atau List produk
              isGridView
                  ? GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.8,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                      itemCount: _filteredProducts.length,
                      itemBuilder: (context, index) {
                        return _buildProductCard(_filteredProducts[index]);
                      },
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _filteredProducts.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _buildProductListItem(
                            _filteredProducts[index],
                          ),
                        );
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard(Product product) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${product.name} ditambahkan ke keranjang')),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 4),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: _getCategoryColor(product.category),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Center(
                  child: Image.asset(
                    product.image,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.image,
                        size: 60,
                        color: Colors.grey,
                      );
                    },
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        _formatRupiah(product.currentPrice),
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _formatRupiah(product.originalPrice),
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '${product.discount}%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductListItem(Product product) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 4),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: _getCategoryColor(product.category),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
            ),
            child: Center(
              child: Image.asset(
                product.image,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.image, size: 60, color: Colors.grey);
                },
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        _formatRupiah(product.currentPrice),
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _formatRupiah(product.originalPrice),
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${product.discount}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatRupiah(double amount) {
    final int value = (amount * 15000).round();
    final String formatted = value.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'),
      (Match match) => '${match[1]}.',
    );
    return 'Rp $formatted';
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Sepatu':
        return Colors.green[50]!;
      case 'Tas':
        return Colors.pink[50]!;
      case 'Gaun':
        return Colors.purple[50]!;
      case 'Jam':
        return Colors.blue[50]!;
      case 'Kaos':
        return Colors.yellow[50]!;
      default:
        return Colors.grey[50]!;
    }
  }
}
