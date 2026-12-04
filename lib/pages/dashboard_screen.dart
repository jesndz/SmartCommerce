import 'package:flutter/material.dart';
import '../data/local_storage.dart';
import '../models/product_model.dart';
import '../widgets/cart_badge.dart';
import '../widgets/product_list_item.dart';
import '../widgets/side_drawer.dart';
import 'cart_screen.dart';
import 'product_details_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _search = TextEditingController();
  final _searchFocus = FocusNode();
  String _category = 'All';
  String _sort = 'Featured';
  final Set<String> _favorites = <String>{};

  static const _ink = Color(0xFF17182E);
  static const _blue = Color(0xFF7628D7);
  static const _coral = Color(0xFF91D52B);
  static const _paper = Color(0xFFF6F6FA);
  static const _categories = [
    ('All', Icons.grid_view_rounded),
    ('Electronics', Icons.devices_rounded),
    ('Accessories', Icons.headphones_rounded),
    ('Home Office', Icons.chair_alt_rounded),
    ('Gaming', Icons.sports_esports_rounded),
  ];

  List<Product> get _products {
    var items = LocalData.searchProducts(_search.text.trim());
    if (_category != 'All') {
      items = items.where((p) => p.category == _category).toList();
    }
    items = List<Product>.from(items);
    switch (_sort) {
      case 'Price: Low to high': items.sort((a, b) => a.price.compareTo(b.price)); break;
      case 'Price: High to low': items.sort((a, b) => b.price.compareTo(a.price)); break;
      case 'Top rated': items.sort((a, b) => b.rating.compareTo(a.rating)); break;
      case 'Name: A to Z': items.sort((a, b) => a.name.compareTo(b.name)); break;
    }
    return items;
  }

  void _openProduct(Product p) => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: p)),
  ).then((_) { if (mounted) setState(() {}); });

  void _openCart() => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const CartScreen()),
  ).then((_) { if (mounted) setState(() {}); });

  void _quickAdd(Product p) {
    final ok = LocalData.addToCart(p);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating,
      content: Text(ok ? '${p.name} added to your bag' : 'Stock limit reached for ${p.name}'),
      action: SnackBarAction(label: 'VIEW BAG', onPressed: _openCart),
    ));
  }

  @override
  void dispose() { _search.dispose(); _searchFocus.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _paper,
    drawer: const SideDrawer(),
    body: LayoutBuilder(builder: (context, c) {
      final wide = c.maxWidth >= 900;
      final pad = c.maxWidth < 600 ? 18.0 : c.maxWidth < 1100 ? 30.0 : 48.0;
      final columns = c.maxWidth < 520 ? 2 : c.maxWidth < 820 ? 3 : c.maxWidth < 1160 ? 4 : 5;
      final products = _products;
      final featured = LocalData.products.isNotEmpty ? LocalData.products.first : null;
      return Center(child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1500),
        child: CustomScrollView(slivers: [
          SliverToBoxAdapter(child: Padding(
            padding: EdgeInsets.fromLTRB(pad, 18, pad, 12),
            child: Row(children: [
              Builder(builder: (ctx) => _roundAction(Icons.menu_rounded, () => Scaffold.of(ctx).openDrawer())),
              const SizedBox(width: 13),
              Container(width: 46, height: 46, decoration: BoxDecoration(color: const Color(0xFFF0E6FB), borderRadius: BorderRadius.circular(14)), padding: const EdgeInsets.all(3),
                child: Image.asset('assets/branding/smartcommerce_mark.png', fit: BoxFit.contain)),
              const SizedBox(width: 10),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('SMARTCOMMERCE', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, letterSpacing: 1.2, color: _ink)),
                Text('A smarter way to shop', style: TextStyle(fontSize: 10, color: Color(0xFF85869A))),
              ])),
              _roundAction(Icons.search_rounded, () => _searchFocus.requestFocus()),
              const SizedBox(width: 8),
              CartBadge(itemCount: LocalData.getCartItemCount(), onTap: _openCart),
            ]),
          )),
          SliverToBoxAdapter(child: Padding(
            padding: EdgeInsets.fromLTRB(pad, 18, pad, 30),
            child: _hero(context, featured, wide),
          )),
          SliverToBoxAdapter(child: Padding(
            padding: EdgeInsets.symmetric(horizontal: pad),
            child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('THE SMART EDIT', style: TextStyle(color: _blue, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 2)),
                SizedBox(height: 5),
                Text('Find your next favorite.', style: TextStyle(color: _ink, fontSize: 25, height: 1.1, fontWeight: FontWeight.w900, letterSpacing: -.8)),
              ])),
              Text('${LocalData.products.length} PRODUCTS', style: const TextStyle(fontSize: 10, letterSpacing: 1, fontWeight: FontWeight.w800, color: Color(0xFF898A9C))),
            ]),
          )),
          SliverToBoxAdapter(child: Padding(
            padding: EdgeInsets.fromLTRB(pad, 20, pad, 14),
            child: Container(height: 54, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: const Color(0xFFE9EAF1))),
              child: TextField(focusNode: _searchFocus, controller: _search, onChanged: (_) => setState(() {}), decoration: InputDecoration(
                hintText: 'Search gadgets, accessories, workspace…', hintStyle: const TextStyle(fontSize: 12, color: Color(0xFF9A9BAD)),
                prefixIcon: const Icon(Icons.search_rounded, color: _blue),
                suffixIcon: _search.text.isEmpty ? const Icon(Icons.tune_rounded, color: Color(0xFF9A9BAD)) : IconButton(icon: const Icon(Icons.close), onPressed: () { _search.clear(); setState(() {}); }),
                border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 17),
              )),
            ),
          )),
          SliverToBoxAdapter(child: SizedBox(height: 58, child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: pad), scrollDirection: Axis.horizontal,
            itemCount: _categories.length, separatorBuilder: (_, __) => const SizedBox(width: 9),
            itemBuilder: (context, i) {
              final item = _categories[i]; final selected = _category == item.$1;
              return InkWell(onTap: () => setState(() => _category = item.$1), borderRadius: BorderRadius.circular(15),
                child: AnimatedContainer(duration: const Duration(milliseconds: 180), padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                  decoration: BoxDecoration(color: selected ? _ink : Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: selected ? _ink : const Color(0xFFE7E8F0))),
                  child: Row(children: [Icon(item.$2, size: 16, color: selected ? Colors.white : _blue), const SizedBox(width: 8), Text(item.$1, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: selected ? Colors.white : _ink))]),
                ),
              );
            },
          ))),
          SliverToBoxAdapter(child: Padding(
            padding: EdgeInsets.fromLTRB(pad, 27, pad, 13),
            child: Row(children: [
              const Expanded(child: Text('Picked for you', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: _ink, letterSpacing: -.5))),
              Container(padding: const EdgeInsets.symmetric(horizontal: 11), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE7E8F0))),
                child: DropdownButtonHideUnderline(child: DropdownButton<String>(value: _sort, borderRadius: BorderRadius.circular(12), style: const TextStyle(fontSize: 11, color: _ink, fontWeight: FontWeight.w700), items: ['Featured','Price: Low to high','Price: High to low','Top rated','Name: A to Z'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(), onChanged: (v) => setState(() => _sort = v!))),
              ),
            ]),
          )),
          if (products.isEmpty) SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(50), child: Center(child: Column(children: [const Icon(Icons.search_off_rounded, size: 48, color: Color(0xFFB7B8C6)), const SizedBox(height: 12), const Text('Nothing matched that search.', style: TextStyle(fontWeight: FontWeight.w800, color: _ink)), TextButton(onPressed: () { _search.clear(); setState(() => _category = 'All'); }, child: const Text('Reset filters'))]))))
          else SliverPadding(padding: EdgeInsets.fromLTRB(pad, 0, pad, 44), sliver: SliverToBoxAdapter(child: GridView.builder(
            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: products.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: columns, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: c.maxWidth < 520 ? .66 : .76),
            itemBuilder: (context, i) { final p = products[i]; return ProductListItem(
              product: p, isGrid: true, isFavorite: _favorites.contains(p.id),
              onFavorite: () => setState(() { _favorites.contains(p.id) ? _favorites.remove(p.id) : _favorites.add(p.id); }),
              onTap: () => _openProduct(p), onAddToCart: () => _quickAdd(p),
            ); },
          ))),
        ]),
      ));
    }),
  );

  Widget _roundAction(IconData icon, VoidCallback onTap) => Material(
    color: Colors.white, borderRadius: BorderRadius.circular(14), child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(14),
      child: SizedBox(width: 42, height: 42, child: Icon(icon, color: _ink, size: 20))),
  );

  Widget _hero(BuildContext context, Product? product, bool wide) => Container(
    constraints: const BoxConstraints(minHeight: 260), clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF22264F), Color(0xFF7628D7), Color(0xFF9B63EB)]), borderRadius: BorderRadius.circular(30)),
    child: Stack(children: [
      Positioned(right: -45, top: -85, child: Container(width: 270, height: 270, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white.withAlpha(25), width: 35)))),
      Positioned(right: 25, bottom: -55, child: Icon(Icons.auto_awesome_rounded, size: 230, color: Colors.white.withAlpha(18))),
      Padding(padding: EdgeInsets.all(wide ? 38 : 25), child: Row(children: [
        Expanded(flex: 6, child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7), decoration: BoxDecoration(color: _coral, borderRadius: BorderRadius.circular(30)), child: const Text('UPGRADE YOUR EVERYDAY', style: TextStyle(fontSize: 9, letterSpacing: 1.2, color: Colors.white, fontWeight: FontWeight.w900))),
          const SizedBox(height: 20),
          Text('Good finds.\nGreat feelings.', style: TextStyle(color: Colors.white, fontSize: wide ? 43 : 32, height: 1.02, fontWeight: FontWeight.w900, letterSpacing: -1.6)),
          const SizedBox(height: 12),
          const Text('Thoughtful tech and everyday essentials,\nall in one smarter marketplace.', style: TextStyle(color: Color(0xFFE8D8F8), fontSize: 12, height: 1.5)),
          const SizedBox(height: 22),
          FilledButton(onPressed: () { setState(() { _category = 'All'; _search.clear(); }); }, style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: _ink, padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 15)), child: const Row(mainAxisSize: MainAxisSize.min, children: [Text('Explore collection', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 11)), SizedBox(width: 10), Icon(Icons.arrow_forward_rounded, size: 16)])),
        ])),
        if (wide && product != null) Expanded(flex: 4, child: Container(height: 220, margin: const EdgeInsets.only(left: 20), padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white.withAlpha(245), borderRadius: BorderRadius.circular(26)), child: Image.asset(product.imageUrl, fit: BoxFit.contain, errorBuilder: (_, __, ___) => const Icon(Icons.shopping_bag_outlined, size: 80, color: _blue)))),
      ])),
    ]),
  );
}
