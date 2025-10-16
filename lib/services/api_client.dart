import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  static const _base = '143.198.118.203:8100';
  static const _user = 'test';
  static const _pass = 'test2023';

  static Map<String, String> _headers({bool jsonBody = false}) {
    final basic = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    return {
      'Authorization': basic,
      if (jsonBody) 'Content-Type': 'application/json',
    };
  }

  static Future<http.Response> get(String path) {
    final url = Uri.http(_base, path);
    return http.get(url, headers: _headers());
  }

  static Future<http.Response> post(String path, Map<String, dynamic> body) {
    final url = Uri.http(_base, path);
    return http.post(url, headers: _headers(jsonBody: true), body: jsonEncode(body));
  }
}
