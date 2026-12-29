import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:material_ui/material_ui.dart';

class LocaleProvider extends ChangeNotifier {
  final _storage = const FlutterSecureStorage();
  Locale locale = const Locale('ar');

  Future<void> load() async {
    final code = await _storage.read(key: 'lang');
    if (code != null) {
      locale = Locale(code);
      notifyListeners();
    }
  }

  Future<void> toggle() async {
    locale = Locale(locale.languageCode == 'ar' ? 'en' : 'ar');
    notifyListeners();
    await _storage.write(key: 'lang', value: locale.languageCode);
  }
}
