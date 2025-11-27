import 'package:flutter/material.dart';
import 'package:whitelabel_app/modules/products/product_detail_page.dart';
import 'package:whitelabel_app/modules/products/search_by_id_page.dart';
import 'modules/login/login_page.dart';
import 'modules/products/product_list_page.dart';
import 'modules/home/home_page.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    "/login": (_) => LoginPage(),
    "/home": (_) => HomePage(),
    "/products": (_) => ProductListPage(),
    "/product_detail": (ctx) {
      final args = ModalRoute.of(ctx)?.settings.arguments as Map?;
      return ProductDetailPage(
        provider: args?['provider'] ?? 'brazil',
        providerId: args?['providerId']?.toString() ?? '1',
        preview: args?['preview'],
      );
    },

    "/search_by_id": (_) => SearchByIdPage(),
  };
}
