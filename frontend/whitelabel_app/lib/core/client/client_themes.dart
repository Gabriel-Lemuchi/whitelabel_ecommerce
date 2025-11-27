//Esse arquivo aplica um tema diferente para cada cliente (devnology, in8, etc.).

import 'package:flutter/material.dart';

class ClientThemes {
  static ThemeData getTheme(String client) {
    switch (client) {
      case "devnology":
        return ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.green,
            primary: const Color.fromARGB(
              255,
              54,
              255,
              64,
            ), // Cor forte para AppBar
            primaryContainer: const Color.fromARGB(
              255,
              0,
              255,
              26,
            ), // Fundo suave
            surface: Colors.green.shade50, // Fundo das telas
            brightness: Brightness.light,
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: const Color.fromARGB(255, 0, 255, 13),
            foregroundColor: const Color.fromARGB(255, 218, 255, 219),
          ),
          useMaterial3: true,
        );

      case "in8":
        return ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.purple,
            primary: const Color.fromARGB(
              255,
              233,
              45,
              201,
            ), // Header roxo forte
            primaryContainer: const Color.fromARGB(
              255,
              255,
              159,
              255,
            ), // Fundo suave
            surface: Colors.purple.shade50,
            brightness: Brightness.light,
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: const Color.fromARGB(255, 225, 44, 207),
            foregroundColor: Colors.white,
          ),
          useMaterial3: true,
        );

      default:
        return ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.white,
            primary: Colors.blueGrey,
            primaryContainer: Colors.white,
            surface: Colors.white,
            brightness: Brightness.light,
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.blueGrey,
            foregroundColor: Colors.white,
          ),
          useMaterial3: true,
        );
    }
  }
}
