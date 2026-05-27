import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  String? _token;
  String? _email;
  String? _loginError;

  bool get isLoggedIn => _token != null;
  String? get userEmail => _email;
  String? get loginError => _loginError;

  Future<bool> login({
    required String username,
    required String password,
  }) async {
    _loginError = null;
    final uri = Uri.parse('https://fakestoreapi.com/auth/login');
    try {
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );
      print('AuthService.login => ${response.statusCode}: ${response.body}');
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final body = jsonDecode(response.body) as Map<String, dynamic>;
        _token = body['token'] as String?;
        _email = username;
        return _token != null;
      }
      _loginError = 'HTTP ${response.statusCode}: ${response.body}';
    } catch (error) {
      _loginError = error.toString();
      print('AuthService.login error => $_loginError');
    }
    return false;
  }

  void logout() {
    _token = null;
    _email = null;
  }
}
