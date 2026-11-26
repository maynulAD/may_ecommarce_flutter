import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'https://ecom-rs8e.onrender.com/api';
  static String? token;
  static Future<void> loadToken() async { final p = await SharedPreferences.getInstance(); token = p.getString('token'); }
  static Future<void> saveToken(String value) async { token = value; final p = await SharedPreferences.getInstance(); await p.setString('token', value); }
  static Future<void> logout() async { token = null; final p = await SharedPreferences.getInstance(); await p.remove('token'); }

  Future<dynamic> request(String method, String path, {Map<String,dynamic>? body, Map<String,String>? query, bool auth = false}) async {
    final uri = Uri.parse('$baseUrl$path').replace(queryParameters: query);
    final headers = <String,String>{'Content-Type':'application/json','Accept':'application/json'};
    if (auth && token != null) headers['token'] = token!;
    late http.Response response;
    switch (method) {
      case 'POST': response = await http.post(uri, headers: headers, body: jsonEncode(body ?? {})); break;
      case 'PATCH': response = await http.patch(uri, headers: headers, body: jsonEncode(body ?? {})); break;
      case 'DELETE': response = await http.delete(uri, headers: headers); break;
      default: response = await http.get(uri, headers: headers);
    }
    dynamic data;
    try { data = response.body.isEmpty ? {} : jsonDecode(response.body); } catch (_) { data = {'message': response.body}; }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      final message = data is Map ? (data['message'] ?? data['error'] ?? 'Request failed (${response.statusCode})') : 'Request failed (${response.statusCode})';
      throw Exception(message);
    }
    return data;
  }
  List<dynamic> listFrom(dynamic data) {
    if (data is List) return data;
    if (data is Map) { for (final k in ['data','results','products','categories','items','docs']) { final v=data[k]; if(v is List) return v; if(v is Map) { for(final kk in ['data','results','docs']) { if(v[kk] is List) return v[kk]; } } } }
    return [];
  }
}
