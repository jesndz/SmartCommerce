import 'package:flutter/material.dart';

import '../data/local_storage.dart';
import '../models/product_model.dart';
import 'product_details_screen.dart';

/// Lesson demonstration: a dynamic ListView.builder backed by the same
/// LocalData.products collection used by the Dashboard's GridView.builder.
class DynamicCatalogScreen extends StatefulWidget {
  const DynamicCatalogScreen({super.key});

  @override
  State<DynamicCatalogScreen> createState() => _DynamicCatalogScreenState();
}

class _DynamicCatalogScreenState extends State<DynamicCatalogScreen> {
  final _searchController = TextEditingController();
  String _category = 'All';

  static const _categories = [
    'All', 'Electronics', 'Accessories', 'Home Office', 'Gaming',
  ];

  List<Product> get _visibleProducts {
    final matches = LocalData.searchProducts(_searchController.text.trim());
    return _category == 'All'
        ? matches
        : matches.where((product) => product.category == _category).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openProduct(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(product: product),
      ),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final products = _visibleProducts;
    return Scaffold(
      backgroundColor: const Color(0xFFF7F6F2),
      appBar: AppBar(title: const Text('The full collection')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1050),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search name, description, or category',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                      icon: const Icon(Icons.clear),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: DropdownButtonFormField<String>(
                  value: _category,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: _categories
                      .map((category) => DropdownMenuItem(
                            value: category,
                            child: Text(category),
                          ))
                      .toList(),
                  onChanged: (value) => setState(() => _category = value ?? 'All'),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text('Available products',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    Text('${products.length} items'),
                  ],
                ),
              ),
              Expanded(
                child: products.isEmpty
                    ? const Center(child: Text('No products match your search.'))
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(10),
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.asset(
                                  product.imageUrl,
                                  width: 76,
                                  height: 76,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const SizedBox(
                                    width: 76,
                                    height: 76,
                                    child: Icon(Icons.image_not_supported),
                                  ),
                                ),
                              ),
                              title: Text(product.name,
                                  maxLines: 1, overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontWeight: FontWeight.w700)),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 4),
                                  Text(product.category),
                                  Text('₱${product.price.toStringAsFixed(2)}'),
                                  Text('Stock: ${product.stockQuantity}'),
                                ],
                              ),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => _openProduct(product),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
