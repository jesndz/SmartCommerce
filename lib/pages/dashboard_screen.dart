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
  String _category = 'All';
  String _sort = 'Featured';
  static const _ink = Color(0xFF201A35);
  static const _violet = Color(0xFF6546D7);
  static const _lime = Color(0xFFD9F36A);
  static const _categories = ['All', 'Electronics', 'Accessories', 'Home Office', 'Gaming'];

  List<Product> get _products {
    var items = LocalData.searchProducts(_search.text.trim());
    if (_category != 'All') items = items.where((p) => p.category == _category).toList();
    items = List<Product>.from(items);
    switch (_sort) {
      case 'Price: Low to high': items.sort((a,b) => a.price.compareTo(b.price)); break;
      case 'Price: High to low': items.sort((a,b) => b.price.compareTo(a.price)); break;
      case 'Top rated': items.sort((a,b) => b.rating.compareTo(a.rating)); break;
      case 'Name: A to Z': items.sort((a,b) => a.name.compareTo(b.name)); break;
    }
    return items;
  }

  void _openProduct(Product p) => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: p))).then((_) { if(mounted) setState((){}); });
  void _openCart() => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())).then((_) { if(mounted) setState((){}); });
  void _quickAdd(Product p) {
    final ok = LocalData.addToCart(p);
    setState((){});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(behavior: SnackBarBehavior.floating, content: Text(ok ? '${p.name} added to your bag' : 'Stock limit reached for ${p.name}'), action: SnackBarAction(label: 'VIEW BAG', onPressed: _openCart)));
  }
  @override
  void dispose() { _search.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF7F6F2),
    drawer: const SideDrawer(),
    appBar: AppBar(
      backgroundColor: const Color(0xFFF7F6F2), foregroundColor: _ink, elevation: 0,
      leading: Builder(builder: (ctx) => IconButton(icon: const Icon(Icons.menu_rounded), onPressed: () => Scaffold.of(ctx).openDrawer())),
      title: Row(children: [Image.asset('assets/branding/smartcommerce_mark.png', height: 32, errorBuilder: (_,__,___)=>const Icon(Icons.shopping_bag_outlined)), const SizedBox(width: 9), const Text('smartcommerce', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: -1.1, color: _ink))]),
      actions: [CartBadge(itemCount: LocalData.getCartItemCount(), onTap: _openCart), const SizedBox(width: 12)],
    ),
    body: LayoutBuilder(builder: (context, c) {
      final pad = c.maxWidth < 600 ? 16.0 : 32.0;
      final cols = c.maxWidth < 520 ? 2 : c.maxWidth < 850 ? 3 : c.maxWidth < 1180 ? 4 : 5;
      return Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1440), child: CustomScrollView(slivers: [
        SliverToBoxAdapter(child: Padding(padding: EdgeInsets.fromLTRB(pad, 12, pad, 22), child: _hero(c.maxWidth))),
        SliverToBoxAdapter(child: Padding(padding: EdgeInsets.symmetric(horizontal: pad), child: Row(children: [const Expanded(child: Text('Find your next favorite', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: _ink, letterSpacing: -.7))), Text('${LocalData.products.length} curated finds', style: const TextStyle(color: Colors.black45, fontSize: 12))]))),
        SliverToBoxAdapter(child: Padding(padding: EdgeInsets.fromLTRB(pad, 14, pad, 12), child: TextField(controller: _search, onChanged: (_) => setState((){}), decoration: InputDecoration(prefixIcon: const Icon(Icons.search_rounded), hintText: 'Search gadgets, accessories, workspace…', filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none), suffixIcon: _search.text.isEmpty ? const Icon(Icons.tune_rounded) : IconButton(icon: const Icon(Icons.close), onPressed: () { _search.clear(); setState((){}); }))))),
        SliverToBoxAdapter(child: SizedBox(height: 48, child: ListView.separated(padding: EdgeInsets.symmetric(horizontal: pad), scrollDirection: Axis.horizontal, itemCount: _categories.length, separatorBuilder: (_,__)=>const SizedBox(width: 8), itemBuilder: (_,i) { final s = _category == _categories[i]; return ChoiceChip(label: Text(_categories[i]), selected: s, onSelected: (_) => setState(()=>_category=_categories[i]), selectedColor: _ink, backgroundColor: Colors.white, side: BorderSide(color: s ? _ink : const Color(0xFFE9E6E0)), labelStyle: TextStyle(color: s ? Colors.white : _ink, fontWeight: FontWeight.w700)); }))),
        SliverToBoxAdapter(child: Padding(padding: EdgeInsets.fromLTRB(pad, 22, pad, 12), child: Row(children: [const Expanded(child: Text('The good stuff', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, color: _ink))), Container(padding: const EdgeInsets.symmetric(horizontal: 10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: DropdownButtonHideUnderline(child: DropdownButton<String>(value: _sort, borderRadius: BorderRadius.circular(12), items: ['Featured','Price: Low to high','Price: High to low','Top rated','Name: A to Z'].map((s)=>DropdownMenuItem(value:s,child:Text(s,style:const TextStyle(fontSize:12)))).toList(), onChanged:(v)=>setState(()=>_sort=v!))))]))),
        if (_products.isEmpty) SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(50), child: Center(child: Column(children: [const Icon(Icons.search_off_rounded, size: 48, color: Colors.black26), const SizedBox(height: 12), const Text('No products found', style: TextStyle(fontWeight: FontWeight.bold)), TextButton(onPressed: () { _search.clear(); setState(()=>_category='All'); }, child: const Text('Clear filters'))]))))
        else SliverPadding(padding: EdgeInsets.fromLTRB(pad, 0, pad, 36), sliver: SliverGrid(delegate: SliverChildBuilderDelegate((ctx,i) { final p = _products[i]; return ProductListItem(product:p, onTap:()=>_openProduct(p), onAddToCart:()=>_quickAdd(p), isGrid:true); }, childCount:_products.length), gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:cols, crossAxisSpacing:14, mainAxisSpacing:14, childAspectRatio:c.maxWidth<520 ? .64 : .72)))
      ])));
    }),
  );

  Widget _hero(double width) => Container(padding: EdgeInsets.all(width < 600 ? 22 : 34), decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors:[Color(0xFF28203F),Color(0xFF5037A2),Color(0xFF765BE5)]), borderRadius: BorderRadius.circular(28)), child: Stack(children: [Positioned(right:-8, bottom:-35, child: Icon(Icons.shopping_bag_rounded, size: width<600?145:210, color:Colors.white.withAlpha(18))), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Container(padding: const EdgeInsets.symmetric(horizontal:11,vertical:6), decoration: BoxDecoration(color:_lime,borderRadius:BorderRadius.circular(30)), child: const Text('YOUR EVERYDAY UPGRADE',style:TextStyle(color:_ink,fontSize:10,fontWeight:FontWeight.w900,letterSpacing:1))), const SizedBox(height:18), Text('A little more\nawesome, daily.', style: TextStyle(color:Colors.white,fontSize:width<600?31:43,height:1.03,fontWeight:FontWeight.w900,letterSpacing:-1.5)), const SizedBox(height:12), const Text('Discover smart finds for work, play, and everything in between.',style:TextStyle(color:Color(0xFFDCD5F7),fontSize:13)), const SizedBox(height:20), FilledButton.icon(style:FilledButton.styleFrom(backgroundColor:_lime,foregroundColor:_ink,padding:const EdgeInsets.symmetric(horizontal:17,vertical:14)), onPressed:()=>setState(()=>_category='All'), icon:const Icon(Icons.explore_outlined,size:18), label:const Text('Explore collection',style:TextStyle(fontWeight:FontWeight.w900)))]) ]));
}
