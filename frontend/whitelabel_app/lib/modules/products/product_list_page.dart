import 'package:flutter/material.dart';
import 'product_controller.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  _ProductListPageState createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  List<Map<String, dynamic>> products = [];
  String filter = "";
  bool loading = false;

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future loadProducts() async {
    setState(() => loading = true);
    try {
      final list = await ProductController.getProducts();
      setState(() => products = list);
    } catch (e) {
      setState(() => products = []);
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Erro ao carregar produtos")));
      }
    } finally {
      setState(() => loading = false);
    }
  }

  String _getName(Map<String, dynamic> p) {
    return (p['name'] ??
            p['nome'] ??
            p['title'] ??
            p['product_name'] ??
            'Sem nome')
        .toString();
  }

  String _getDescription(Map<String, dynamic> p) {
    return (p['description'] ??
            p['descricao'] ??
            p['product_description'] ??
            '')
        .toString();
  }

  String? _getImage(Map<String, dynamic> p) {
    if (p['image'] != null && p['image'].toString().isNotEmpty)
      return p['image'].toString();
    if (p['imagem'] != null && p['imagem'].toString().isNotEmpty)
      return p['imagem'].toString();
    if (p['picture'] != null && p['picture'].toString().isNotEmpty)
      return p['picture'].toString();
    if (p['images'] is List && p['images'].isNotEmpty) return p['images'][0];
    return null;
  }

  String _formatPrice(dynamic p) {
    try {
      if (p == null) return 'R\$ 0,00';
      final num value = (p is num) ? p : num.parse(p.toString());
      return 'R\$ ${value.toStringAsFixed(2).replaceAll('.', ',')}';
    } catch (e) {
      return 'R\$ 0,00';
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = products.where((p) {
      final name = _getName(p).toLowerCase();
      return name.contains(filter.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text('Produtos')),
      body: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(12),
              child: TextField(
                decoration: InputDecoration(
                  label: Text('Filtrar produtos...'),
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => setState(() => filter = v),
              ),
            ),
            if (loading) LinearProgressIndicator(),
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (_, i) {
                  final p = filtered[i];
                  final imageUrl = _getImage(p);

                  final provider =
                      p['provider'] ?? p['providerType'] ?? 'brazil';
                  final providerId =
                      p['providerId'] ??
                      p['provider_id'] ??
                      p['raw']?['id']?.toString() ??
                      '';

                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: ListTile(
                      onTap: () {
                        if (providerId.toString().isNotEmpty) {
                          Navigator.pushNamed(
                            context,
                            '/product_detail',
                            arguments: {
                              'provider': provider,
                              'providerId': providerId,
                              'preview': p,
                            },
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("ID do produto indisponível"),
                            ),
                          );
                        }
                      },
                      leading: imageUrl != null
                          ? Image.network(
                              imageUrl,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  Icon(Icons.image_not_supported),
                            )
                          : Icon(Icons.image_not_supported, size: 40),
                      title: Text(_getName(p)),
                      subtitle: Text(
                        _getDescription(p),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Text(_formatPrice(p['price'])),
                    ),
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
