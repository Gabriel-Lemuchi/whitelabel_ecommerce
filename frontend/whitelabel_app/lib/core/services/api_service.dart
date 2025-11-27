import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  /// URL base onde o backend NestJS está rodando.
  static const String baseUrl = "http://localhost:3000";

  /// Token JWT retornado no login.
  /// Quando presente, é enviado automaticamente no header Authorization.
  static String? token;

  /// Identificador do cliente (whitelabel).
  /// Ele muda a interface e também é enviado ao backend para diferenciar qual cliente está acessando.
  static String clientHost = Uri.base.host;

  static void setClientHostFromEmail(String email) {
    try {
      final domain = email.split('@').last.trim().toLowerCase();

      //Se o email conter "dev":
      if (domain.contains('dev')) {
        clientHost = 'devnology';
      }
      //Se o email conter "in8":
      else if (domain.contains('in8')) {
        clientHost = 'in8';
      } else {
        // Se o domínio não representa um cliente conhecido, usa o host padrão.
        clientHost = Uri.base.host;
      }
    } catch (e) {
      // Em caso de erro, volta ao valor padrão.
      clientHost = Uri.base.host;
    }
  }

  /// Função auxiliar para sobrescrever o clientHost manualmente.
  /// Usada em casos onde queremos forçar um cliente específico.
  static void setClientHost(String client) {
    clientHost = client;
  }

  static Map<String, String> _headers() {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'x-client-host': clientHost,
      'client': clientHost,
    };

    // Se existir token, inclui no header
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }

  //Esse é o método post
  static Future<dynamic> post(String endpoint, Map body) async {
    final response = await http.post(
      Uri.parse("$baseUrl$endpoint"),
      body: jsonEncode(body),
      headers: _headers(),
    );

    // Verifica se a resposta é boa
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      // Lança exceção contendo o status e a resposta completa
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
  }

  /// Retorna o JSON decodificado se a resposta for positiva.
  static Future<dynamic> get(String endpoint) async {
    final response = await http.get(
      Uri.parse("$baseUrl$endpoint"),
      headers: _headers(),
    );

    // Aqui ele envia a resposta com sucesso
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      // Caso contrário, lança erro para ser tratado na UI
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
  }
}
