import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:library_project/constants/data.dart';
import 'package:library_project/l10n/app_strings.dart';
import 'package:library_project/provider/locale_provider.dart';

void showMessage(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
}

String? validatePhone(BuildContext context, String? v) =>
    RegExp(r'^09\d{8}$').hasMatch(v?.trim() ?? '')
    ? null
    : context.tr('bad_phone');

String? validatePassword(BuildContext context, String? v) =>
    (v ?? '').length >= 4 ? null : context.tr('short_pass');

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return TextButton(
      onPressed: () => context.read<LocaleProvider>().toggle(),
      child: Text(
        isArabic ? 'English' : 'العربية',
        style: TextStyle(color: IconTheme.of(context).color),
      ),
    );
  }
}

/// يعرض التحميل أو الخطأ أو الفراغ، وإلا يعرض المحتوى
class StatusView extends StatelessWidget {
  const StatusView({
    super.key,
    required this.status,
    required this.error,
    required this.isEmpty,
    required this.onRetry,
    required this.child,
  });

  final ServiceStatus status;
  final String error;
  final bool isEmpty;
  final VoidCallback onRetry;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (status == ServiceStatus.initial || status == ServiceStatus.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (status == ServiceStatus.error) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(error, textAlign: TextAlign.center),
            TextButton(onPressed: onRetry, child: Text(context.tr('retry'))),
          ],
        ),
      );
    }
    if (isEmpty) return Center(child: Text(context.tr('empty')));
    return child;
  }
}
