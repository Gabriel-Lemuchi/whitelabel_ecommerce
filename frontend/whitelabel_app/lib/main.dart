import 'package:flutter/material.dart';
import 'core/client/client_themes.dart';
import 'core/client/theme_notifier.dart'; // <- aqui
import 'app_routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  themeNotifier.value = ClientThemes.getTheme("default"); // <- sempre default
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeData>(
      valueListenable: themeNotifier,
      builder: (_, theme, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'E-commerce Whitelabel',
          theme: theme.copyWith(
            scaffoldBackgroundColor: theme.colorScheme.surface,
          ),
          initialRoute: "/login",
          routes: AppRoutes.routes,
        );
      },
    );
  }
}
