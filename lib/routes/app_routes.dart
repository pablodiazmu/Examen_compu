import 'package:flutter/material.dart';

import '../login_pages/login_page.dart';
import '../login_pages/register_page.dart';
import '../pages/home_page.dart';

import '../pages/products_list_screen.dart';
import '../pages/product_add_screen.dart';
import '../pages/product_edit_screen.dart';
import '../models/example_product_list.dart';

import '../pages/categories_list_screen.dart';
import '../pages/category_add_screen.dart';
import '../pages/category_edit_screen.dart';
import '../models/category.dart';

import '../pages/providers_list_screen.dart';
import '../pages/provider_add_screen.dart';
import '../pages/provider_edit_screen.dart';
import '../models/provider.dart';

class AppRoutes {
  static const initialRoute = 'login';

  static Map<String, Widget Function(BuildContext)> routes = {
    'login': (context) => const LoginPage(),
    'register': (context) => const RegisterPage(),
    'home': (context) => const HomePage(),
    'products': (context) => const ProductsListScreen(),
    'product_add': (context) => const ProductAddScreen(),
    'categories': (context) => const CategoriesListScreen(),
    'categorias': (context) => const CategoriesListScreen(),
    'category_add': (context) => const CategoryAddScreen(),
    'providers': (context) => const ProvidersListScreen(),
    'proveedores': (context) => const ProvidersListScreen(),
    'provider_add': (context) => const ProviderAddScreen(),
  };

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    if (settings.name == 'product_edit') {
      final args = settings.arguments;
      if (args is Listado) {
        return MaterialPageRoute(builder: (_) => ProductEditScreen(product: args));
      }
    }
    if (settings.name == 'category_edit') {
      final args = settings.arguments;
      if (args is CategoryItem) {
        return MaterialPageRoute(builder: (_) => CategoryEditScreen(category: args));
      }
    }
    if (settings.name == 'provider_edit') {
      final args = settings.arguments;
      if (args is ProviderItem) {
        return MaterialPageRoute(builder: (_) => ProviderEditScreen(provider: args));
      }
    }
    return MaterialPageRoute(
      builder: (_) => const Scaffold(body: Center(child: Text('Ruta no encontrada'))),
    );
  }
}