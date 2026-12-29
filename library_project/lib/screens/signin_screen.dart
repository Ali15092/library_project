import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import 'package:library_project/components/common.dart';
import 'package:library_project/l10n/app_strings.dart';
import 'package:library_project/provider/authonticating_provider.dart';
import 'package:library_project/screens/tabs_screen.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;
    final error = await context
        .read<AuthProvider>()
        .signUp(_name.text.trim(), _phone.text.trim(), _password.text);
    if (!mounted) return;
    if (error != null) return showMessage(context, error);
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const TabsScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final loading = context.watch<AuthProvider>().isLoading;
    return Scaffold(
      appBar: AppBar(
          title: Text(context.tr('signup')),
          actions: const [LanguageButton()]),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              TextFormField(
                controller: _name,
                decoration:
                    InputDecoration(labelText: context.tr('full_name')),
                validator: (v) => (v ?? '').trim().length < 3
                    ? context.tr('bad_name')
                    : null,
              ),
              TextFormField(
                controller: _phone,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                decoration: InputDecoration(labelText: context.tr('phone')),
                validator: (v) => validatePhone(context, v),
              ),
              TextFormField(
                controller: _password,
                obscureText: true,
                decoration:
                    InputDecoration(labelText: context.tr('password')),
                validator: (v) => validatePassword(context, v),
              ),
              TextFormField(
                controller: _confirm,
                obscureText: true,
                decoration: InputDecoration(labelText: context.tr('confirm')),
                validator: (v) =>
                    v != _password.text ? context.tr('mismatch') : null,
              ),
              FilledButton(
                onPressed: loading ? null : _signUp,
                child: Text(context.tr('signup')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
