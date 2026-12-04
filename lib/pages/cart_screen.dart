import 'package:flutter/material.dart';
import '../data/local_storage.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  static const _ink = Color(0xFF17182E);
  static const _blue = Color(0xFF7628D7);
  static const _coral = Color(0xFF91D52B);
  String _money(double value) => '₱${value.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    final items = LocalData.cart.values.toList();
    final total = LocalData.getCartTotal();
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FA),
      appBar: AppBar(backgroundColor: const Color(0xFFF6F6FA), foregroundColor: _ink, title: const Text('YOUR SHOPPING BAG', style: TextStyle(fontSize: 13, letterSpacing: 1.2, fontWeight: FontWeight.w900))),
      body: items.isEmpty ? _empty() : LayoutBuilder(builder: (context, constraints) {
        final wide = constraints.maxWidth > 780;
        final list = ListView.separated(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 24), itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = items[index];
            return Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFE8E9F1))), child: Row(children: [
              Container(width: 100, height: 100, padding: const EdgeInsets.all(9), decoration: BoxDecoration(color: const Color(0xFFF0F1FA), borderRadius: BorderRadius.circular(15)), child: Image.asset(item.product.imageUrl, fit: BoxFit.contain, errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported_outlined))),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(item.product.category.toUpperCase(), style: const TextStyle(fontSize: 8, letterSpacing: 1, color: _blue, fontWeight: FontWeight.w900)),
                const SizedBox(height: 5), Text(item.product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w900, color: _ink, fontSize: 12)),
                const SizedBox(height: 5), Text(_money(item.product.price), style: const TextStyle(color: _blue, fontWeight: FontWeight.w900, fontSize: 12)),
                const SizedBox(height: 9), Row(children: [
                  _qtyButton(Icons.remove, () => _change(item.product.id, item.quantity - 1)),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.w900, color: _ink))),
                  _qtyButton(Icons.add, item.quantity < item.product.stockQuantity ? () => _change(item.product.id, item.quantity + 1) : null),
                  const Spacer(), IconButton(tooltip: 'Remove item', onPressed: () => setState(() => LocalData.removeFromCart(item.product.id)), icon: const Icon(Icons.delete_outline_rounded, color: _coral, size: 20)),
                ]),
              ])),
            ]));
          },
        );
        final summary = _summary(total);
        if (wide) return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: list), SizedBox(width: 345, child: Padding(padding: const EdgeInsets.fromLTRB(0, 18, 18, 18), child: summary))]);
        return Column(children: [Expanded(child: list), Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), child: summary)]);
      }),
    );
  }

  Widget _summary(double total) => Container(padding: const EdgeInsets.all(21), decoration: BoxDecoration(color: _ink, borderRadius: BorderRadius.circular(23)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('ORDER OVERVIEW', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.6, color: Color(0xFFD9BDF3))),
    const SizedBox(height: 18),
    _line('Items (${LocalData.getCartItemCount()})', _money(total)),
    const SizedBox(height: 12), _line('Delivery', 'Not charged in demo'),
    const Padding(padding: EdgeInsets.symmetric(vertical: 15), child: Divider(color: Color(0xFF41435F), height: 1)),
    _line('Total', _money(total), bold: true),
    const SizedBox(height: 19),
    SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: _checkout, style: FilledButton.styleFrom(backgroundColor: _coral, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), icon: const Icon(Icons.lock_outline_rounded, size: 17), label: const Text('COMPLETE CHECKOUT', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: .7)))),
    const SizedBox(height: 10), const Text('Demo checkout · No real payment is collected', textAlign: TextAlign.center, style: TextStyle(fontSize: 9, color: Color(0xFFBFC0D0))),
  ]));

  Widget _line(String label, String value, {bool bold = false}) => Row(children: [Expanded(child: Text(label, style: TextStyle(color: bold ? Colors.white : const Color(0xFFBFC0D0), fontWeight: bold ? FontWeight.w900 : FontWeight.w500, fontSize: bold ? 13 : 11))), Text(value, style: TextStyle(color: bold ? const Color(0xFFB5E86A) : Colors.white, fontWeight: FontWeight.w900, fontSize: bold ? 16 : 11))]);

  Widget _qtyButton(IconData icon, VoidCallback? tap) => Material(color: const Color(0xFFF0E6FB), borderRadius: BorderRadius.circular(9), child: InkWell(onTap: tap, borderRadius: BorderRadius.circular(9), child: SizedBox(width: 29, height: 29, child: Icon(icon, size: 15, color: tap == null ? Colors.black26 : _blue))));
  void _change(String id, int quantity) => setState(() => LocalData.updateQuantity(id, quantity));

  Widget _empty() => Center(child: Padding(padding: const EdgeInsets.all(25), child: Column(mainAxisSize: MainAxisSize.min, children: [
    Container(width: 112, height: 112, decoration: const BoxDecoration(color: Color(0xFFF0E6FB), shape: BoxShape.circle), child: const Icon(Icons.shopping_bag_outlined, size: 48, color: _blue)),
    const SizedBox(height: 22), const Text('Your bag is waiting.', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: _ink)),
    const SizedBox(height: 8), const Text('Good things belong here. Add a product to get started.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF85869A), fontSize: 12)),
    const SizedBox(height: 20), FilledButton(onPressed: () => Navigator.pop(context), style: FilledButton.styleFrom(backgroundColor: _blue, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15)), child: const Text('EXPLORE PRODUCTS', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: .7))),
  ])));

  Future<void> _checkout() async {
    if (LocalData.cart.isEmpty) return;
    final total = LocalData.getCartTotal();
    final count = LocalData.getCartItemCount();
    final confirmed = await showDialog<bool>(context: context, builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      title: const Text('Place demo order?', style: TextStyle(fontWeight: FontWeight.w900, color: _ink)),
      content: Text('You are checking out $count item(s) with a total of ${_money(total)}. This is a demonstration only; no payment will be processed.'),
      actions: [TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('KEEP SHOPPING')), FilledButton(onPressed: () => Navigator.pop(dialogContext, true), style: FilledButton.styleFrom(backgroundColor: _blue), child: const Text('CONFIRM ORDER'))],
    ));
    if (confirmed != true || !mounted) return;
    LocalData.clearCart();
    setState(() {});
    await showDialog<void>(context: context, builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      icon: const Icon(Icons.check_circle_rounded, color: Color(0xFF2B9B70), size: 48),
      title: const Text('Order confirmed!', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w900, color: _ink)),
      content: const Text('Your demo order has been completed successfully.', textAlign: TextAlign.center),
      actions: [Center(child: FilledButton(onPressed: () { Navigator.pop(dialogContext); Navigator.pop(context); }, style: FilledButton.styleFrom(backgroundColor: _blue), child: const Text('DONE')))],
    ));
  }
}
