import 'api_service.dart';

class AuthService {
  // Lança exceção em erro (LoginPage já trata)
  static Future<void> login(String email, String password) async {
    // Define o clientHost baseado no e-mail
    ApiService.setClientHostFromEmail(email);

    final data = await ApiService.post("/auth/login", {
      "email": email,
      "password": password,
    });

    if (data != null && data["access_token"] != null) {
      ApiService.token = data["access_token"];
      return;
    }

    throw Exception('Login failed');
  }
}
