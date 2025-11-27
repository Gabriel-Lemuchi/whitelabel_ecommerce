import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../products/product_controller.dart';

/// Essa é a tela de detalhes do produto, mostradas ao clicar individualmente nela.
/// Exibe imagem, nome, descrição e preço.
class ProductDetailPage extends StatefulWidget {
  final String provider;
  final String providerId;
  final Map? preview;

  const ProductDetailPage({
    super.key,
    required this.provider,
    required this.providerId,
    this.preview,
  });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  Map<String, dynamic>? product;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadProduct();
  }

  Future<void> loadProduct() async {
    try {
      // Exibe um preview instantaneamente
      if (widget.preview != null) {
        setState(() {
          product = Map<String, dynamic>.from(widget.preview!);
          loading = false;
        });
      }

      // Busca oficial
      final result = await ProductController.getProduct(
        provider: widget.provider,
        providerId: widget.providerId,
      );

      if (!mounted) return;

      setState(() {
        product = result;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);

      // Snackbar via GetX
      Get.snackbar("Erro", "Não foi possível carregar o produto.");
    }
  }

  /// Essas funções são auxiliares para lidar com fontes variadas de dados das APIs
  String _getImage(Map p) {
    if (p['image'] != null) return p['image'];
    if (p['imagem'] != null) return p['imagem'];
    if (p['picture'] != null) return p['picture'];
    if (p['gallery'] is List && p['gallery'].isNotEmpty) return p['gallery'][0];
    if (p['images'] is List && p['images'].isNotEmpty) return p['images'][0];
    return "";
  }

  String _getName(Map p) {
    return (p['name'] ??
            p['nome'] ??
            p['title'] ??
            p['product_name'] ??
            "Sem nome")
        .toString();
  }

  String _getDescription(Map p) {
    return (p['description'] ??
            p['descricao'] ??
            p['product_description'] ??
            "")
        .toString();
  }

  double _getPrice(Map p) {
    try {
      final val = p['price'] ?? p['preco'];
      return val is num ? val.toDouble() : double.parse(val.toString());
    } catch (_) {
      return 0.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Tema muda com base no cliente
    final bgColor = Theme.of(context).colorScheme.primaryContainer;

    if (loading) {
      return Scaffold(
        backgroundColor: bgColor,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (product == null) {
      return Scaffold(
        backgroundColor: bgColor,
        body: const Center(child: Text("Produto não encontrado")),
      );
    }

    final imageUrl = _getImage(product!);
    final name = _getName(product!);
    final desc = _getDescription(product!);
    final price = _getPrice(product!);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(title: Text(name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (imageUrl.isNotEmpty)
            SizedBox(
              height: 250,
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.broken_image, size: 80),
              ),
            )
          else
            const Icon(Icons.image_not_supported, size: 80),

          const SizedBox(height: 20),

          Text(
            name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Text(desc, style: const TextStyle(fontSize: 16)),

          const SizedBox(height: 20),

          Text(
            "Preço: R\$ ${price.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
