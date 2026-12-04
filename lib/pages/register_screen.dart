import 'package:flutter/material.dart';
import '../data/local_storage.dart';
import '../models/user_model.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _showPassword = false;
  bool _showConfirm = false;
  bool _loading = false;
  static const _ink = Color(0xFF17182E);
  static const _blue = Color(0xFF4655E8);
  static const _coral = Color(0xFFFF806B);

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    final user = User(fullName: _name.text.trim(), email: _email.text.trim(), password: _password.text);
    final success = LocalData.registerUser(user);
    setState(() => _loading = false);
    if (!success) {
      _message('Email already exists. Please use a different email.');
      return;
    }
    await showDialog<void>(context: context, barrierDismissible: false, builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      icon: const Icon(Icons.check_circle_rounded, color: Color(0xFF2B9B70), size: 48),
      title: const Text('You’re all set!', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w900, color: _ink)),
      content: const Text('Your SmartCommerce account has been created. Sign in to start exploring.', textAlign: TextAlign.center),
      actions: [Center(child: FilledButton(onPressed: () { Navigator.pop(dialogContext); Navigator.pop(context); }, style: FilledButton.styleFrom(backgroundColor: _blue), child: const Text('CONTINUE TO SIGN IN')))],
    ));
  }

  void _message(String message) => showDialog<void>(context: context, builder: (ctx) => AlertDialog(title: const Text('Registration issue'), content: Text(message), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK'))]));

  @override
  void dispose() { _name.dispose(); _email.dispose(); _password.dispose(); _confirm.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(backgroundColor: _ink, appBar: AppBar(backgroundColor: _ink, foregroundColor: Colors.white, elevation: 0, title: const Text('CREATE ACCOUNT', style: TextStyle(fontSize: 12, letterSpacing: 1.4, fontWeight: FontWeight.w900))), body: SafeArea(child: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 570), child: Container(padding: const EdgeInsets.all(27), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)), child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    Container(width: 48, height: 48, decoration: BoxDecoration(color: _blue, borderRadius: BorderRadius.circular(15)), child: const Icon(Icons.person_add_alt_1_rounded, color: Colors.white)),
    const SizedBox(height: 20), const Text('Make room for better finds.', style: TextStyle(fontSize: 25, color: _ink, fontWeight: FontWeight.w900, letterSpacing: -.8)),
    const SizedBox(height: 7), const Text('Create your account and join the marketplace.', style: TextStyle(fontSize: 11, color: Color(0xFF85869A))),
    const SizedBox(height: 24),
    _field(_name, 'Full name', Icons.person_outline_rounded, capitalization: TextCapitalization.words, validator: (v) => v == null || v.trim().length < 3 ? 'Enter your full name' : null),
    const SizedBox(height: 13),
    _field(_email, 'Email address', Icons.mail_outline_rounded, keyboard: TextInputType.emailAddress, validator: (v) { final s = v?.trim() ?? ''; if (s.isEmpty) return 'Enter your email'; if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(s)) return 'Enter a valid email'; return null; }),
    const SizedBox(height: 13),
    _field(_password, 'Password', Icons.lock_outline_rounded, obscure: !_showPassword, suffix: IconButton(onPressed: () => setState(() => _showPassword = !_showPassword), icon: Icon(_showPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined)), validator: (v) => v == null || v.length < 3 ? 'Password must be at least 3 characters' : null),
    const SizedBox(height: 13),
    _field(_confirm, 'Confirm password', Icons.verified_user_outlined, obscure: !_showConfirm, suffix: IconButton(onPressed: () => setState(() => _showConfirm = !_showConfirm), icon: Icon(_showConfirm ? Icons.visibility_off_outlined : Icons.visibility_outlined)), validator: (v) => v != _password.text ? 'Passwords do not match' : null),
    const SizedBox(height: 22),
    SizedBox(height: 52, child: FilledButton(onPressed: _loading ? null : _register, style: FilledButton.styleFrom(backgroundColor: _blue, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), child: _loading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('CREATE MY ACCOUNT', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .8, fontSize: 11)))),
    const SizedBox(height: 14),
    Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('Already have an account?', style: TextStyle(fontSize: 11, color: Color(0xFF85869A))), TextButton(onPressed: () => Navigator.pop(context), child: const Text('Sign in', style: TextStyle(color: _blue, fontWeight: FontWeight.w900, fontSize: 11)))]),
    const SizedBox(height: 3), const Text('Your account is stored locally for this academic demo.', textAlign: TextAlign.center, style: TextStyle(fontSize: 9, color: Color(0xFFB0B1BD))),
  ]))))))));

  Widget _field(TextEditingController controller, String label, IconData icon, {TextInputType? keyboard, bool obscure = false, Widget? suffix, TextCapitalization capitalization = TextCapitalization.none, String? Function(String?)? validator}) => TextFormField(controller: controller, keyboardType: keyboard, obscureText: obscure, textCapitalization: capitalization, validator: validator, decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon, color: _blue, size: 19), suffixIcon: suffix, filled: true, fillColor: const Color(0xFFF6F7FC), contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 16), border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide.none), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: Color(0xFFE9EAF1))), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: _blue, width: 1.5))));
}
