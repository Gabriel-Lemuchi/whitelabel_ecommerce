//Página de login

import 'package:flutter/material.dart';
import '../../core/services/auth_service.dart';
import '../../core/client/client_detector.dart';
import '../../core/client/client_themes.dart';
import '../../core/client/theme_notifier.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final password = TextEditingController();
  bool loading = false;

  void login() async {
    setState(() => loading = true);

    try {
      await AuthService.login(email.text, password.text);

      //Detecta o cliente a partir do email
      ClientDetector.setClientFromEmail(email.text);

      //Atualiza o tema global
      themeNotifier.value = ClientThemes.getTheme(ClientDetector.getClient());

      setState(() => loading = false);
      if (!context.mounted) return;

      //Após ser feito o login, redireciona para a página "home"
      Navigator.pushReplacementNamed(context, "/home");
    } catch (e) {
      setState(() => loading = false);
      if (!context.mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login inválido: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: email,
              decoration: const InputDecoration(labelText: "E-mail"),
            ),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Senha"),
            ),
            const SizedBox(height: 20),
            loading
                ? const CircularProgressIndicator()
                : ElevatedButton(onPressed: login, child: const Text("Entrar")),
          ],
        ),
      ),
    );
  }
}
