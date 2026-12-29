import 'package:library_project/models/user.dart';
import 'package:library_project/services/authonticating_service.dart'; // عدّل اسم الملف
import 'package:material_ui/material_ui.dart';

class AuthProvider extends ChangeNotifier {
  final _service = AuthonticatingService();

  User? user;
  bool isLoading = false;
  String? _resetToken;

  Future<String?> _run(Future<void> Function() action) async {
    isLoading = true;
    notifyListeners();
    try {
      await action();
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> login(String phone, String password) => _run(() async {
        user = await _service.login(phone: phone, password: password);
      });

  Future<String?> signUp(String name, String phone, String password) =>
      _run(() async {
        user = await _service.singUpUser(
            name: name, phone: phone, password: password);
      });

  Future<String?> sendCode(String phone) =>
      _run(() => _service.sendCode(phone: phone));

  Future<String?> verifyCode(String phone, String otp) => _run(() async {
        final data = await _service.verifyCode(phone: phone, otp: otp);
        _resetToken = data['token'];
      });

Future<String?> resetPassword(String phone, String password) async {
  if (_resetToken == null) return 'Please verify the code first';
  return _run(() => _service.resetPassword(
      phone: phone, resetToken: _resetToken!, password: password));
}

Future<String?> logout() => _run(() async {
      await _service.logout();
      user = null;
      _resetToken = null;
    });
}