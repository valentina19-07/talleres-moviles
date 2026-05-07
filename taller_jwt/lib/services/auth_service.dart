import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';
import '../models/user_model.dart';

class AuthService {
  Future<UserModel> login(String email, String password) async {
    final response = await http.post(
      Uri.parse(AppConstants.loginEndpoint),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({'email': email, 'password': password}),
    );

    final body = jsonDecode(response.body);
    print('LOGIN RESPONSE: $body');

    if (response.statusCode == 200) {
      return UserModel.fromJson(body);
    } else {
      final msg = body['message'] ?? 'Error al iniciar sesión';
      throw Exception(msg);
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(AppConstants.registerEndpoint),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );

    print('REGISTER RESPONSE: ${response.statusCode} - ${response.body}');

    if (response.statusCode != 200 && response.statusCode != 201) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Error al registrar usuario');
    }
  }
}