import '../../core/services/api_service.dart';

/// Controlador responsável por centralizar todas as operações relacionadas a produtos.
class ProductController {
  /// Busca todos os produtos disponíveis na API.
  static Future<List<Map<String, dynamic>>> getProducts() async {
    final res = await ApiService.get("/products");

    // Caso a API retorne um array diretamente
    if (res is List) {
      return res.map((e) => Map<String, dynamic>.from(e)).toList();
    }

    // Caso a API retorne um objeto contendo "data"
    if (res is Map && res['data'] is List) {
      return (res['data'] as List)
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }

    // Se nada funcionar, retorna lista vazia
    return [];
  }

  /// Busca um produto por provider + providerId.
  /// Exemplo:
  /// - provider = "brazil", providerId = "12"
  static Future<Map<String, dynamic>?> getProduct({
    required String provider,
    required String providerId,
  }) async {
    try {
      final res = await ApiService.get('/products/$provider/$providerId');

      if (res is Map) {
        return Map<String, dynamic>.from(res);
      }
    } catch (_) {}

    return null; // Se a API falhar ou não encontrar o produto
  }

  /// Aqui é onde a busca por ID é feita.
  static Future<Map<String, dynamic>?> getProductByAnyId(String id) async {
    try {
      final resId = await ApiService.get('/products/id/$id');
      if (resId is Map) return Map<String, dynamic>.from(resId);
    } catch (_) {}

    try {
      final resGlobal = await ApiService.get('/products/$id');
      if (resGlobal is Map) return Map<String, dynamic>.from(resGlobal);
    } catch (_) {}

    try {
      final resBrazil = await ApiService.get('/products/brazil/$id');
      if (resBrazil is Map) return Map<String, dynamic>.from(resBrazil);
    } catch (_) {}

    try {
      final resEurope = await ApiService.get('/products/europe/$id');
      if (resEurope is Map) return Map<String, dynamic>.from(resEurope);
    } catch (_) {}

    return null;
  }
}
