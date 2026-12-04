import 'package:flutter/material.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});
  static const _ink = Color(0xFF17182E);
  static const _blue = Color(0xFF4655E8);
  static const _coral = Color(0xFFFF806B);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF6F6FA),
    appBar: AppBar(title: const Text('ABOUT SMARTCOMMERCE', style: TextStyle(fontSize: 12, letterSpacing: 1.2, fontWeight: FontWeight.w900))),
    body: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 900), child: ListView(padding: const EdgeInsets.all(20), children: [
      Container(padding: const EdgeInsets.all(26), decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [_ink, _blue]), borderRadius: BorderRadius.circular(27)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: 54, height: 54, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: const Icon(Icons.shopping_bag_rounded, color: _blue, size: 28)),
        const SizedBox(height: 21), const Text('SmartCommerce', style: TextStyle(color: Colors.white, fontSize: 29, fontWeight: FontWeight.w900, letterSpacing: -1)),
        const SizedBox(height: 5), const Text('Your digital marketplace.', style: TextStyle(color: Color(0xFFDDE0FF), fontSize: 13)),
        const SizedBox(height: 18), Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7), decoration: BoxDecoration(color: _coral, borderRadius: BorderRadius.circular(30)), child: const Text('VERSION 3.0.0', style: TextStyle(color: Colors.white, fontSize: 9, letterSpacing: 1.2, fontWeight: FontWeight.w900))),
      ])),
      const SizedBox(height: 23),
      const Text('A simpler way to discover everyday essentials.', style: TextStyle(color: _ink, fontSize: 21, height: 1.2, fontWeight: FontWeight.w900, letterSpacing: -.5)),
      const SizedBox(height: 9), const Text('SmartCommerce is a Flutter and Dart e-commerce prototype created to demonstrate a complete local shopping journey — from account registration and product discovery to cart management and demo checkout.', style: TextStyle(color: Color(0xFF707184), fontSize: 12, height: 1.65)),
      const SizedBox(height: 22),
      const Text('WHAT YOU CAN DO', style: TextStyle(color: _blue, fontSize: 10, letterSpacing: 1.7, fontWeight: FontWeight.w900)),
      const SizedBox(height: 12),
      GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: MediaQuery.of(context).size.width < 560 ? 1 : 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: MediaQuery.of(context).size.width < 560 ? 4.3 : 3.4, children: const [
        _Feature(icon: Icons.person_outline_rounded, title: 'Account access', detail: 'Register and sign in with the local user list.'),
        _Feature(icon: Icons.grid_view_rounded, title: 'Product discovery', detail: 'Search, filter, sort, and browse a dynamic catalog.'),
        _Feature(icon: Icons.shopping_bag_outlined, title: 'Shopping bag', detail: 'Add, view, update, and remove cart items.'),
        _Feature(icon: Icons.devices_rounded, title: 'Responsive layout', detail: 'Layouts adapt across phones, tablets, and desktop widths.'),
      ]),
      const SizedBox(height: 23),
      Container(padding: const EdgeInsets.all(19), decoration: BoxDecoration(color: const Color(0xFFFFF1EE), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFFFD8D0))), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Icon(Icons.privacy_tip_outlined, color: _coral), SizedBox(width: 9), Text('DATA & PRIVACY', style: TextStyle(color: _ink, fontWeight: FontWeight.w900, letterSpacing: 1, fontSize: 11))]),
        SizedBox(height: 10),
        Text('This academic prototype stores demo user records and cart contents in local in-memory collections. The information is not sent to a production commerce service, and registrations or cart contents may reset after a page refresh or app restart. Do not enter real or sensitive personal information.', style: TextStyle(color: Color(0xFF6F6061), fontSize: 11, height: 1.6)),
        SizedBox(height: 9),
        Text('The project references the Philippine Data Privacy Act (RA 10173) as a learning context; this prototype is not a certification of legal compliance.', style: TextStyle(color: Color(0xFF6F6061), fontSize: 10, height: 1.5, fontWeight: FontWeight.w700)),
      ])),
      const SizedBox(height: 20),
      const Center(child: Text('BUILT WITH FLUTTER + DART', style: TextStyle(color: Color(0xFF9A9BAA), fontSize: 9, letterSpacing: 1.5, fontWeight: FontWeight.w900))),
    ]))),
  );
}

class _Feature extends StatelessWidget {
  final IconData icon;
  final String title;
  final String detail;
  const _Feature({required this.icon, required this.title, required this.detail});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: const Color(0xFFE8E9F1))), child: Row(children: [Container(width: 39, height: 39, decoration: BoxDecoration(color: const Color(0xFFE9EAFE), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: const Color(0xFF4655E8), size: 19)), const SizedBox(width: 11), Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(color: Color(0xFF17182E), fontWeight: FontWeight.w900, fontSize: 11)), const SizedBox(height: 3), Text(detail, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF85869A), fontSize: 9, height: 1.35))]))]));
}
