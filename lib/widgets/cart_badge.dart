import 'package:flutter/material.dart';

class CartBadge extends StatelessWidget {
  final int itemCount;
  final VoidCallback onTap;
  const CartBadge({super.key, required this.itemCount, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(14),
    child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(14), child: SizedBox(width: 42, height: 42, child: Stack(alignment: Alignment.center, children: [
      const Icon(Icons.shopping_bag_outlined, color: Color(0xFF17182E), size: 21),
      if (itemCount > 0) Positioned(right: 5, top: 4, child: Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2), constraints: const BoxConstraints(minWidth: 16, minHeight: 16), decoration: BoxDecoration(color: const Color(0xFF91D52B), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white, width: 1.5)), child: Text(itemCount > 99 ? '99+' : '$itemCount', textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.w900)))),
    ]))),
  );
}
