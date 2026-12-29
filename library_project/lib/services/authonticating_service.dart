import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';
import 'package:library_project/models/user.dart';

class AuthonticatingService {
  final _storage = const FlutterSecureStorage();

  Future<User> login({
    required String phone,
    required String password,
  }) async {
    final data = await Api().post(
      url: '${Links.baseUrl}/login',
      body: {'phone': phone, 'password': password},
    );
    await _storage.write(key: 'token', value: data['token']);
    return User.fromJson(data['user']);
  }

  Future<User> singUpUser({
    required String name,
    required String phone,
    required String password,
  }) async {
    final data = await Api().post(
      url: '${Links.baseUrl}/register',
      body: {'name': name, 'phone': phone, 'password': password},
    );
    await _storage.write(key: 'token', value: data['token']);
    return User.fromJson(data['user']);
  }

  Future<void> sendCode({required String phone}) async {
    await Api().post(
      url: '${Links.baseUrl}/forgetPassword',
      body: {'phone': phone},
    );
  }

  Future<dynamic> verifyCode({
    required String phone,
    required String otp,
  }) async {
    return await Api().post(
      url: '${Links.baseUrl}/forgetPassword/sendCode',
      body: {'phone': phone, 'otp': otp},
    );
  }

  Future<void> resetPassword({
    required String phone,
    required String resetToken,
    required String password,
  }) async {
    await Api().post(
      url: '${Links.baseUrl}/resetPassword',
      body: {'phone': phone, 'token': resetToken, 'password': password},
    );
  }

  Future<void> logout() async {
  final token = await _storage.read(key: 'token');
  await Api().post(url: '${Links.baseUrl}/logout', body: {}, token: token);
  await _storage.delete(key: 'token');
}

}