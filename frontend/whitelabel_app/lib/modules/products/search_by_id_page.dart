import 'package:flutter/material.dart';
import '../products/product_controller.dart';

class SearchByIdPage extends StatefulWidget {
  const SearchByIdPage({super.key});

  @override
  State<SearchByIdPage> createState() => _SearchByIdPageState();
}

class _SearchByIdPageState extends State<SearchByIdPage> {
  final idController = TextEditingController();
  bool loading = false;
  Map<String, dynamic>? result;

  Future<void> search() async {
    final id = idController.text.trim();
    if (id.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Digite um ID válido")));
      return;
    }

    setState(() {
      loading = true;
      result = null;
    });

    try {
      final product = await ProductController.getProductByAnyId(id);
      setState(() => result = product);
      if (product == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Produto não encontrado")));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Erro ao buscar produto: $e")));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    idController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Buscar produto por ID")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: idController,
              decoration: InputDecoration(
                labelText: "ID do produto (ex: 1 ou brazil-12 ou europe-12)",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),
            loading
                ? CircularProgressIndicator()
                : Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: search,
                          child: Text("Buscar"),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            idController.clear();
                            setState(() => result = null);
                          },
                          child: Text("Limpar"),
                        ),
                      ),
                    ],
                  ),
            SizedBox(height: 20),
            if (result != null)
              Card(
                child: ListTile(
                  title: Text(result!['name'] ?? result!['nome'] ?? "Sem nome"),
                  subtitle: Text(
                    result!['description'] ?? result!['descricao'] ?? "",
                  ),
                  trailing: Text("R\$ ${result!['price'] ?? '0,00'}"),
                  onTap: () {
                    final provider = result!['provider'];
                    final providerId =
                        result!['providerId'] ??
                        result!['provider_id'] ??
                        result!['raw']?['id']?.toString();

                    Navigator.pushNamed(
                      context,
                      "/product_detail",
                      arguments: {
                        'provider': provider ?? 'brazil',
                        'providerId':
                            providerId ??
                            result!['id']?.toString() ??
                            idController.text.trim(),
                        'preview': result,
                      },
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
