import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/category.dart';

class CategoriesProvider extends ChangeNotifier {
  final String _base = '143.198.118.203:8100';
  final String _user = 'test';
  final String _pass = 'test2023';

  List<CategoryItem> items = [];
  bool loading = false;
  String? error;

  int? lastStatus;
  String? lastBody;

  Future<void> fetchAll() async {
    loading = true;
    error = null;
    lastStatus = null;
    lastBody = null;
    items = [];
    notifyListeners();
    try {
      final ok = await _tryFetch('ejemplos/category_list_rest/') ||
          await _tryFetch('ejemplos/category_list_rest');
      if (!ok && error == null) error = 'No se pudo cargar la lista';
    } catch (e) {
      error = 'Error de conexión';
      lastBody = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<bool> _tryFetch(String path) async {
    final client = http.Client();
    try {
      final url = Uri.http(_base, path);
      final auth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';

      final res = await client
          .get(
            url,
            headers: {
              'Authorization': auth,
              'Accept': 'application/json',
              'Accept-Encoding': 'identity',
              'Connection': 'close',
            },
          )
          .timeout(const Duration(seconds: 12));

      lastStatus = res.statusCode;
      lastBody = res.body;

      if (res.statusCode != 200) return false;

      final decoded = _safeJsonDecode(res.body);
      if (decoded == null) return false;

      final list = _extractList(decoded);
      if (list == null) return false;

      items = list.whereType<Map<String, dynamic>>().map(CategoryItem.fromJson).toList();
      return items.isNotEmpty;
    } catch (e) {
      error ??= 'Conexión cerrada o incompleta';
      lastBody = e.toString();
      return false;
    } finally {
      client.close();
    }
  }

  dynamic _safeJsonDecode(String body) {
    try {
      final first = json.decode(body);
      if (first is String) {
        try {
          return json.decode(first);
        } catch (_) {
          return first;
        }
      }
      return first;
    } catch (_) {
      return null;
    }
  }

  List<dynamic>? _extractList(dynamic decoded) {
    if (decoded is List) return decoded;
    if (decoded is Map<String, dynamic>) {
      dynamic list = decoded['Listado Categorias'] ??
          decoded['Listado'] ??
          decoded['listado'] ??
          decoded['data'] ??
          decoded['results'];
      if (list == null) return null;
      if (list is String) {
        try {
          final parsed = json.decode(list);
          if (parsed is List) return parsed;
        } catch (_) {
          return null;
        }
      }
      if (list is List) return list;
    }
    return null;
  }

  Future<String?> addCategory({required String name}) async {
    final url = Uri.http(_base, 'ejemplos/category_add_rest/');
    final auth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final body = {'category_name': name};
    try {
      final res = await http
          .post(
            url,
            headers: {
              'Authorization': auth,
              'Content-Type': 'application/json',
              'Accept-Encoding': 'identity',
              'Connection': 'close',
            },
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 12));
      if (res.statusCode != 200) return 'Error ${res.statusCode}';
      await fetchAll();
      return null;
    } catch (e) {
      return 'Error de conexión';
    }
  }

  Future<String?> updateCategory({
    required int id,
    required String name,
    String state = 'Activa',
  }) async {
    final url = Uri.http(_base, 'ejemplos/category_edit_rest/');
    final auth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final body = {'category_id': id, 'category_name': name, 'category_state': state};
    try {
      final res = await http
          .post(
            url,
            headers: {
              'Authorization': auth,
              'Content-Type': 'application/json',
              'Accept-Encoding': 'identity',
              'Connection': 'close',
            },
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 12));
      if (res.statusCode != 200) return 'Error ${res.statusCode}';
      await fetchAll();
      return null;
    } catch (e) {
      return 'Error de conexión';
    }
  }

  Future<String?> deleteCategory({required int id}) async {
    final url = Uri.http(_base, 'ejemplos/category_del_rest/');
    final auth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final body = {'category_id': id};
    try {
      final res = await http
          .post(
            url,
            headers: {
              'Authorization': auth,
              'Content-Type': 'application/json',
              'Accept-Encoding': 'identity',
              'Connection': 'close',
            },
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 12));
      if (res.statusCode != 200) return 'Error ${res.statusCode}';
      await fetchAll();
      return null;
    } catch (e) {
      return 'Error de conexión';
    }
  }
}