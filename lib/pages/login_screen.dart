import 'package:flutter/material.dart';
import '../data/local_storage.dart';
import '../models/user_model.dart';
import 'register_screen.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _showPassword = false;
  bool _loading = false;
  static const _ink = Color(0xFF17182E);
  static const _blue = Color(0xFF4655E8);
  static const _coral = Color(0xFFFF806B);

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted) return;
    final User? user = LocalData.loginUser(_emailController.text.trim(), _passwordController.text);
    setState(() => _loading = false);
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Incorrect email or password. Please try again.'), behavior: SnackBarBehavior.floating));
      return;
    }
    LocalData.currentUser = user;
    Navigator.of(context).pushReplacement(PageRouteBuilder<void>(pageBuilder: (_, animation, __) => const DashboardScreen(), transitionsBuilder: (_, animation, __, child) => FadeTransition(opacity: animation, child: child), transitionDuration: const Duration(milliseconds: 400)));
  }

  @override
  void dispose() { _emailController.dispose(); _passwordController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _ink,
    body: LayoutBuilder(builder: (context, constraints) {
      final wide = constraints.maxWidth > 780;
      return SafeArea(child: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(22), child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1050), child: wide ? Row(children: [Expanded(child: _brandPanel()), const SizedBox(width: 28), Expanded(child: _formPanel())]) : Column(children: [_brandPanel(compact: true), const SizedBox(height: 18), _formPanel()])))));
    }),
  );

  Widget _brandPanel({bool compact = false}) => Container(height: compact ? 205 : 520, padding: const EdgeInsets.all(30), decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF4655E8), Color(0xFF252958), Color(0xFF17182E)]), borderRadius: BorderRadius.circular(30)), child: Stack(children: [
    Positioned(right: -45, top: -55, child: Container(width: 210, height: 210, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white.withAlpha(30), width: 28)))),
    Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Row(children: [Container(width: 43, height: 43, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.shopping_bag_rounded, color: _blue)), const SizedBox(width: 11), const Text('SMARTCOMMERCE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1.4, fontSize: 12))]),
      if (!compact) const Spacer(),
      const Text('Shop smart.\nLive better.', style: TextStyle(color: Colors.white, fontSize: 38, height: 1.05, letterSpacing: -1.4, fontWeight: FontWeight.w900)),
      const SizedBox(height: 12),
      const Text('Your everyday essentials, thoughtfully gathered in one place.', style: TextStyle(color: Color(0xFFDDE0FF), fontSize: 12, height: 1.5)),
      const SizedBox(height: 18),
      Row(children: [Container(width: 8, height: 8, decoration: const BoxDecoration(color: _coral, shape: BoxShape.circle)), const SizedBox(width: 8), const Text('A smarter marketplace experience', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.w700))]),
    ]),
  ]));

  Widget _formPanel() => Container(padding: const EdgeInsets.all(28), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)), child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    const Text('WELCOME BACK', style: TextStyle(color: _blue, fontSize: 10, letterSpacing: 2, fontWeight: FontWeight.w900)),
    const SizedBox(height: 8), const Text('Sign in to your space.', style: TextStyle(color: _ink, fontSize: 25, letterSpacing: -.7, fontWeight: FontWeight.w900)),
    const SizedBox(height: 7), const Text('Pick up where your next great find begins.', style: TextStyle(color: Color(0xFF85869A), fontSize: 11)),
    const SizedBox(height: 27),
    _field(_emailController, 'Email address', Icons.mail_outline_rounded, keyboard: TextInputType.emailAddress, validator: (v) { final s = v?.trim() ?? ''; if (s.isEmpty) return 'Enter your email address'; if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(s)) return 'Enter a valid email address'; return null; }),
    const SizedBox(height: 15),
    _field(_passwordController, 'Password', Icons.lock_outline_rounded, obscure: !_showPassword, suffix: IconButton(onPressed: () => setState(() => _showPassword = !_showPassword), icon: Icon(_showPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined)), validator: (v) => v == null || v.isEmpty ? 'Enter your password' : v.length < 3 ? 'Password must be at least 3 characters' : null, onSubmitted: (_) => _login()),
    const SizedBox(height: 23),
    SizedBox(height: 52, child: FilledButton(onPressed: _loading ? null : _login, style: FilledButton.styleFrom(backgroundColor: _blue, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), child: _loading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('SIGN IN', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)), SizedBox(width: 10), Icon(Icons.arrow_forward_rounded, size: 18)]))),
    const SizedBox(height: 18),
    Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('New to SmartCommerce?', style: TextStyle(color: Color(0xFF85869A), fontSize: 11)), TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const RegisterScreen())), child: const Text('Create account', style: TextStyle(color: _blue, fontWeight: FontWeight.w900, fontSize: 11)))]),
    const SizedBox(height: 6), const Text('Academic prototype • Demo authentication', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFFB0B1BD), fontSize: 9)),
  ])));

  Widget _field(TextEditingController controller, String label, IconData icon, {TextInputType? keyboard, bool obscure = false, Widget? suffix, String? Function(String?)? validator, void Function(String)? onSubmitted}) => TextFormField(
    controller: controller, keyboardType: keyboard, obscureText: obscure, onFieldSubmitted: onSubmitted, validator: validator,
    decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon, color: _blue, size: 19), suffixIcon: suffix, filled: true, fillColor: const Color(0xFFF6F7FC), contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 17), border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide.none), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: Color(0xFFE9EAF1))), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: _blue, width: 1.5))),
  );
}
