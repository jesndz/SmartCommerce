import 'package:flutter/material.dart';
import '../data/local_storage.dart';
import '../models/product_model.dart';
import '../widgets/cart_badge.dart';
import '../widgets/product_list_item.dart';
import '../widgets/side_drawer.dart';
import 'cart_screen.dart';
import 'product_details_screen.dart';

/// Lesson demonstration: ListView.builder uses the same local product source
/// as the dashboard's GridView.builder.
class DynamicCatalogScreen extends StatefulWidget {
  const DynamicCatalogScreen({super.key});
  @override
  State<DynamicCatalogScreen> createState() => _DynamicCatalogScreenState();
}

class _DynamicCatalogScreenState extends State<DynamicCatalogScreen> {
  final _searchController = TextEditingController();
  String _category = 'All';
  static const _categories = ['All', 'Electronics', 'Accessories', 'Home Office', 'Gaming'];
  static const _ink = Color(0xFF17182E);
  static const _blue = Color(0xFF7628D7);

  List<Product> get _visibleProducts {
    final matches = LocalData.searchProducts(_searchController.text.trim());
    return _category == 'All' ? matches : matches.where((p) => p.category == _category).toList();
  }

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  void _openProduct(Product product) => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product))).then((_) { if (mounted) setState(() {}); });
  void _openCart() => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())).then((_) { if (mounted) setState(() {}); });
  void _quickAdd(Product product) {
    final ok = LocalData.addToCart(product);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(behavior: SnackBarBehavior.floating, content: Text(ok ? '${product.name} added to your bag' : 'Stock limit reached')));
  }

  @override
  Widget build(BuildContext context) {
    final products = _visibleProducts;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FA),
      drawer: const SideDrawer(),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F6FA), foregroundColor: _ink,
        title: const Text('THE CATALOG', style: TextStyle(fontSize: 14, letterSpacing: 1.4, fontWeight: FontWeight.w900, color: _ink)),
        actions: [CartBadge(itemCount: LocalData.getCartItemCount(), onTap: _openCart), const SizedBox(width: 12)],
      ),
      body: Center(child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1050),
        child: Column(children: [
          Padding(padding: const EdgeInsets.fromLTRB(18, 17, 18, 14), child: Container(width: double.infinity, padding: const EdgeInsets.all(21), decoration: BoxDecoration(color: _ink, borderRadius: BorderRadius.circular(22)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('EVERYTHING, IN ONE PLACE', style: TextStyle(color: Color(0xFF91D52B), fontSize: 9, letterSpacing: 1.7, fontWeight: FontWeight.w900)),
            SizedBox(height: 8), Text('Explore the collection.', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w900, letterSpacing: -.7)),
            SizedBox(height: 5), Text('Find the right gear for your everyday.', style: TextStyle(color: Color(0xFFD9DAF5), fontSize: 11)),
          ]))),
          Padding(padding: const EdgeInsets.fromLTRB(18, 0, 18, 12), child: TextField(controller: _searchController, onChanged: (_) => setState(() {}), decoration: InputDecoration(
            hintText: 'Search name, description, or category', hintStyle: const TextStyle(fontSize: 12), prefixIcon: const Icon(Icons.search_rounded, color: _blue),
            suffixIcon: _searchController.text.isEmpty ? null : IconButton(onPressed: () { _searchController.clear(); setState(() {}); }, icon: const Icon(Icons.close)),
            filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFFE8E9F0))), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFFE8E9F0))),
          ))),
          SizedBox(height: 43, child: ListView.separated(padding: const EdgeInsets.symmetric(horizontal: 18), scrollDirection: Axis.horizontal, itemCount: _categories.length, separatorBuilder: (_, __) => const SizedBox(width: 8), itemBuilder: (_, i) {
            final selected = _category == _categories[i];
            return ChoiceChip(label: Text(_categories[i]), selected: selected, onSelected: (_) => setState(() => _category = _categories[i]), selectedColor: _ink, backgroundColor: Colors.white, side: BorderSide(color: selected ? _ink : const Color(0xFFE4E5EE)), labelStyle: TextStyle(color: selected ? Colors.white : _ink, fontWeight: FontWeight.w800, fontSize: 10));
          })),
          Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 10), child: Row(children: [const Expanded(child: Text('Browse all products', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: _ink))), Text('${products.length} ITEMS', style: const TextStyle(fontSize: 9, letterSpacing: 1, fontWeight: FontWeight.w900, color: Color(0xFF85869A)))])),
          Expanded(child: products.isEmpty ? const Center(child: Text('No products match your search.')) : ListView.builder(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 24), itemCount: products.length,
            itemBuilder: (context, index) { final product = products[index]; return Padding(padding: const EdgeInsets.only(bottom: 11), child: ProductListItem(product: product, onTap: () => _openProduct(product), onAddToCart: () => _quickAdd(product))); },
          )),
        ]),
      )),
    );
  }
}
