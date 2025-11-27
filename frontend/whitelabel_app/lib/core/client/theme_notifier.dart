import 'package:flutter/material.dart';

/*Define globalmente o tema padrão da aplicação.
  Ele será atualizado automaticamente quando o usuário fizer login.
*/
final ValueNotifier<ThemeData> themeNotifier = ValueNotifier(
  ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue.shade50,
      primary: Colors.blue.shade50,
      primaryContainer: Colors.blue.shade50,
      surface: Colors.blue.shade50,
      brightness: Brightness.light,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.blue.shade50,
      foregroundColor: Colors.blueGrey,
    ),
    useMaterial3: true,
  ),
);
