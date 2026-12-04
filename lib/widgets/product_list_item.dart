import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductListItem extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback onAddToCart;
  final bool isGrid;
  final bool isFavorite;
  final VoidCallback? onFavorite;

  const ProductListItem({
    super.key,
    required this.product,
    required this.onTap,
    required this.onAddToCart,
    this.isGrid = false,
    this.isFavorite = false,
    this.onFavorite,
  });

  static const _ink = Color(0xFF17182E);
  static const _blue = Color(0xFF7628D7);
  static const _coral = Color(0xFF91D52B);

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(23),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(23),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(23), border: Border.all(color: const Color(0xFFE9EAF1))),
        clipBehavior: Clip.antiAlias,
        child: isGrid ? _grid() : _list(),
      ),
    ),
  );

  Widget _image({double? height}) => Container(
    height: height,
    width: double.infinity,
    color: const Color(0xFFF1F2FA),
    child: Stack(children: [
      Positioned.fill(child: Padding(padding: const EdgeInsets.all(12), child: Image.asset(product.imageUrl, fit: BoxFit.contain, errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported_outlined, size: 38, color: Colors.black26)))),
      Positioned(left: 10, top: 10, child: Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)), child: Text(product.category.toUpperCase(), style: const TextStyle(fontSize: 8, letterSpacing: .6, fontWeight: FontWeight.w900, color: _blue)))),
      if (onFavorite != null) Positioned(right: 8, top: 8, child: Material(color: Colors.white, shape: const CircleBorder(), child: InkWell(onTap: onFavorite, customBorder: const CircleBorder(), child: Padding(padding: const EdgeInsets.all(7), child: Icon(isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: isFavorite ? _coral : _ink, size: 16))))),
    ]),
  );

  Widget _grid() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Expanded(child: _image()),
    Padding(padding: const EdgeInsets.fromLTRB(13, 12, 13, 13), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [const Icon(Icons.star_rounded, color: Color(0xFFF3B544), size: 15), Text(' ${product.rating.toStringAsFixed(1)}', style: const TextStyle(fontSize: 10, color: Color(0xFF77788C), fontWeight: FontWeight.w700)), const Spacer(), Text(product.stockQuantity > 0 ? 'AVAILABLE' : 'SOLD OUT', style: TextStyle(fontSize: 8, letterSpacing: .4, fontWeight: FontWeight.w900, color: product.stockQuantity > 0 ? const Color(0xFF26815C) : Colors.red))]),
      const SizedBox(height: 7),
      Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: _ink, height: 1.2)),
      const SizedBox(height: 11),
      Row(children: [
        Expanded(child: FittedBox(alignment: Alignment.centerLeft, fit: BoxFit.scaleDown, child: Text('₱${product.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: _ink)))),
        const SizedBox(width: 5),
        SizedBox(width: 34, height: 34, child: IconButton.filled(onPressed: product.stockQuantity > 0 ? onAddToCart : null, style: IconButton.styleFrom(backgroundColor: _blue, foregroundColor: Colors.white, disabledBackgroundColor: Colors.black12, padding: EdgeInsets.zero), icon: const Icon(Icons.add_rounded, size: 19))),
      ]),
    ])),
  ]);

  Widget _list() => Row(children: [
    SizedBox(width: 112, child: _image(height: 112)),
    Expanded(child: Padding(padding: const EdgeInsets.all(13), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w900, color: _ink, fontSize: 13)),
      const SizedBox(height: 4), Text(product.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: Color(0xFF77788C), height: 1.35)),
      const SizedBox(height: 7), Row(children: [Text('₱${product.price.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w900, color: _blue, fontSize: 12)), const SizedBox(width: 9), const Icon(Icons.star_rounded, color: Color(0xFFF3B544), size: 13), Text(product.rating.toStringAsFixed(1), style: const TextStyle(fontSize: 10, color: _ink))]),
    ]))),
    IconButton(onPressed: product.stockQuantity > 0 ? onAddToCart : null, icon: const Icon(Icons.add_shopping_cart_rounded, color: _blue)),
  ]);
}
