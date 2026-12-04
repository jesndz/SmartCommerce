import 'package:flutter/material.dart';
import '../data/local_storage.dart';
import '../models/product_model.dart';
import '../widgets/cart_badge.dart';
import 'cart_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  const ProductDetailsScreen({super.key, required this.product});
  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _quantity = 1;
  bool _favorite = false;
  static const _ink = Color(0xFF17182E);
  static const _blue = Color(0xFF4655E8);
  static const _coral = Color(0xFFFF806B);

  void _openCart() => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())).then((_) { if (mounted) setState(() {}); });

  void _addToBag() {
    final ok = LocalData.addToCart(widget.product, quantity: _quantity);
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('That quantity is above the available stock.')));
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(behavior: SnackBarBehavior.floating, content: Text('${widget.product.name} added to your bag'), action: SnackBarAction(label: 'VIEW BAG', onPressed: _openCart)));
    setState(() => _quantity = 1);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final wide = MediaQuery.of(context).size.width > 760;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FA),
      appBar: AppBar(backgroundColor: const Color(0xFFF6F6FA), foregroundColor: _ink, title: const Text('PRODUCT DETAILS', style: TextStyle(fontSize: 13, letterSpacing: 1.2, fontWeight: FontWeight.w900)), actions: [CartBadge(itemCount: LocalData.getCartItemCount(), onTap: _openCart), const SizedBox(width: 10)]),
      body: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1120), child: SingleChildScrollView(padding: EdgeInsets.all(wide ? 30 : 17), child: wide ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: _photo(p)), const SizedBox(width: 34), Expanded(child: _details(p))]) : Column(children: [_photo(p), const SizedBox(height: 23), _details(p)])))),
    );
  }

  Widget _photo(Product p) => Container(height: MediaQuery.of(context).size.width > 760 ? 520 : 300, width: double.infinity, padding: const EdgeInsets.all(30), decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFE7E9FF), Color(0xFFF4F1FF)]), borderRadius: BorderRadius.circular(30)), child: Stack(children: [
    Positioned(top: 0, right: 0, child: Icon(Icons.auto_awesome_rounded, size: 70, color: _blue.withAlpha(30))),
    Center(child: Image.asset(p.imageUrl, fit: BoxFit.contain, errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported_outlined, size: 65, color: _blue))),
    Positioned(left: 0, bottom: 0, child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)), child: Text(p.category.toUpperCase(), style: const TextStyle(color: _blue, fontSize: 9, letterSpacing: 1, fontWeight: FontWeight.w900)))),
  ]));

  Widget _details(Product p) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('A SMARTER PICK', style: TextStyle(color: _coral, fontSize: 10, letterSpacing: 1.8, fontWeight: FontWeight.w900)),
    const SizedBox(height: 10),
    Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: Text(p.name, style: const TextStyle(fontSize: 31, height: 1.08, fontWeight: FontWeight.w900, color: _ink, letterSpacing: -1.1))), IconButton(onPressed: () => setState(() => _favorite = !_favorite), icon: Icon(_favorite ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: _favorite ? _coral : _ink, size: 25))]),
    const SizedBox(height: 12),
    Row(children: [const Icon(Icons.star_rounded, color: Color(0xFFF3B544), size: 20), Text(' ${p.rating.toStringAsFixed(1)}', style: const TextStyle(fontWeight: FontWeight.w900, color: _ink)), const Text('  ·  Customer rating', style: TextStyle(color: Color(0xFF85869A), fontSize: 11))]),
    const SizedBox(height: 20),
    Text('₱${p.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 29, fontWeight: FontWeight.w900, color: _blue, letterSpacing: -.7)),
    const SizedBox(height: 20),
    const Text('THE DETAILS', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: 1.5, color: _ink)),
    const SizedBox(height: 9),
    Text(p.description, style: const TextStyle(height: 1.7, color: Color(0xFF686A7D), fontSize: 13)),
    const SizedBox(height: 22),
    Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE8E9F1))), child: Row(children: [Container(width: 38, height: 38, decoration: BoxDecoration(color: const Color(0xFFE9F7F0), borderRadius: BorderRadius.circular(12)), child: Icon(p.stockQuantity > 0 ? Icons.inventory_2_outlined : Icons.remove_shopping_cart_outlined, color: p.stockQuantity > 0 ? const Color(0xFF27815D) : Colors.red)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(p.stockQuantity > 0 ? 'Ready to ship' : 'Currently unavailable', style: const TextStyle(fontWeight: FontWeight.w900, color: _ink, fontSize: 12)), Text(p.stockQuantity > 0 ? '${p.stockQuantity} pieces available' : 'Check back later', style: const TextStyle(color: Color(0xFF85869A), fontSize: 10))]))])),
    const SizedBox(height: 22),
    Row(children: [const Expanded(child: Text('Choose quantity', style: TextStyle(fontWeight: FontWeight.w900, color: _ink, fontSize: 12))), _qtyButton(Icons.remove, _quantity > 1 ? () => setState(() => _quantity--) : null), Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: Text('$_quantity', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: _ink))), _qtyButton(Icons.add, _quantity < p.stockQuantity ? () => setState(() => _quantity++) : null)]),
    const SizedBox(height: 20),
    SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: p.stockQuantity < 1 ? null : _addToBag, style: FilledButton.styleFrom(backgroundColor: _ink, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 18), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))), icon: const Icon(Icons.shopping_bag_outlined, size: 18), label: const Text('ADD TO SHOPPING BAG', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: .8)))),
    const SizedBox(height: 12),
    const Center(child: Text('Academic demo checkout · No real payment required', style: TextStyle(fontSize: 10, color: Color(0xFF9293A2)))),
  ]);

  Widget _qtyButton(IconData icon, VoidCallback? onTap) => Material(color: const Color(0xFFE9EAFE), borderRadius: BorderRadius.circular(11), child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(11), child: SizedBox(width: 36, height: 36, child: Icon(icon, size: 17, color: onTap == null ? Colors.black26 : _blue))));
}
