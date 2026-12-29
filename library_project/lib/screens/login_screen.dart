import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import 'package:library_project/components/common.dart';
import 'package:library_project/l10n/app_strings.dart';
import 'package:library_project/provider/authonticating_provider.dart';
import 'package:library_project/screens/forgot_password_screen.dart';
import 'package:library_project/screens/signin_screen.dart';
import 'package:library_project/screens/tabs_screen.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:library_project/constants/links.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  bool _hidden = true;

  @override
  void dispose() {
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _showAdminDialog() {
    return showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.tr('admin_title')),
        content: const SelectableText(Links.dashboardUrl),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.tr('close')),
          ),
          FilledButton(
            onPressed: () => launchUrl(
              Uri.parse(Links.dashboardUrl),
              mode: LaunchMode.externalApplication,
            ),
            child: Text(context.tr('open_dashboard')),
          ),
        ],
      ),
    );
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    final error = await context.read<AuthProvider>().login(
      _phone.text.trim(),
      _password.text,
    );
    if (!mounted) return;
    if (error != null) return showMessage(context, error);
    final auth = context.read<AuthProvider>();
    if (auth.user?.isAdmin ?? false) {
      await auth.logout();
      await const FlutterSecureStorage().delete(key: 'token');
      if (!mounted) return;
      _password.clear();
      await _showAdminDialog();
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const TabsScreen()),
    );
  }

  void _open(Widget screen) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

  @override
  Widget build(BuildContext context) {
    final loading = context.watch<AuthProvider>().isLoading;
    return Scaffold(
      appBar: AppBar(actions: const [LanguageButton()]),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset('assets/Books.png', height: 130),
              const SizedBox(height: 16),
              Text(
                context.tr('welcome'),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _phone,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                decoration: InputDecoration(
                  labelText: context.tr('phone'),
                  prefixIcon: const Icon(Icons.phone),
                ),
                validator: (v) => validatePhone(context, v),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _password,
                obscureText: _hidden,
                decoration: InputDecoration(
                  labelText: context.tr('password'),
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _hidden ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () => setState(() => _hidden = !_hidden),
                  ),
                ),
                validator: (v) =>
                    (v ?? '').isEmpty ? context.tr('required') : null,
              ),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: () => _open(const ForgotPasswordScreen()),
                  child: Text(context.tr('forgot')),
                ),
              ),
              FilledButton(
                onPressed: loading ? null : _login,
                child: loading
                    ? const CircularProgressIndicator()
                    : Text(context.tr('login')),
              ),
              TextButton(
                onPressed: () => _open(const SigninScreen()),
                child: Text(context.tr('signup')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
