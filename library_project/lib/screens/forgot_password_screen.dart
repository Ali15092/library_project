import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import 'package:library_project/components/common.dart';
import 'package:library_project/l10n/app_strings.dart';
import 'package:library_project/provider/authonticating_provider.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phone = TextEditingController();
  final _code = TextEditingController();
  final _password = TextEditingController();
  int _step = 0; // 0 الهاتف، 1 الرمز، 2 كلمة المرور

  @override
  void dispose() {
    _phone.dispose();
    _code.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _next() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final phone = _phone.text.trim();
    final error = switch (_step) {
      0 => await auth.sendCode(phone),
      1 => await auth.verifyCode(phone, _code.text),
      _ => await auth.resetPassword(phone, _password.text),
    };
    if (!mounted) return;
    if (error != null) return showMessage(context, error);
    if (_step < 2) {
      setState(() => _step++);
    } else {
      showMessage(context, context.tr('changed'));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loading = context.watch<AuthProvider>().isLoading;
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('forgot'))),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              if (_step == 0)
                TextFormField(
                  key: const ValueKey('phone'),
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration:
                      InputDecoration(labelText: context.tr('phone')),
                  validator: (v) => validatePhone(context, v),
                ),
              if (_step == 1)
                TextFormField(
                  key: const ValueKey('code'),
                  controller: _code,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(labelText: context.tr('code')),
                  validator: (v) =>
                      (v ?? '').length != 6 ? context.tr('bad_code') : null,
                ),
              if (_step == 2)
                TextFormField(
                  key: const ValueKey('password'),
                  controller: _password,
                  obscureText: true,
                  decoration:
                      InputDecoration(labelText: context.tr('password')),
                  validator: (v) => validatePassword(context, v),
                ),
              FilledButton(
                onPressed: loading ? null : _next,
                child:
                    Text(context.tr(['send_code', 'verify', 'save'][_step])),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
