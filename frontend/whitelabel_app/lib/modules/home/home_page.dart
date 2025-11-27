/* Página principal. Adicionei a funionalidade do usuário escolher listar todos os produtos ou filtrar via id (brazil-12, por exemplo)*/

import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, "/products"),
                child: Text("Listar todos os produtos"),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, "/search_by_id"),
                child: Text("Buscar produto por ID"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
