import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../services/api_service.dart';
import '../models/user.dart';

class AuthRepository {
  final ApiService apiService;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  AuthRepository({required this.apiService});

  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    final resp = await apiService.post('/api/auth/register', body: {
      'name': name,
      'email': email,
      'password': password,
    });

    return _processResponse(resp);
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final resp = await apiService.post('/api/auth/login', body: {
      'email': email,
      'password': password,
    });

    return _processResponse(resp);
  }

  Future<Map<String, dynamic>> me() async {
    final resp = await apiService.get('/api/auth/me');
    return _processResponse(resp);
  }

  Future<void> persistToken(String token) async {
    await _storage.write(key: 'auth_token', value: token);
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: 'auth_token');
  }

  Future<String?> getToken() async {
    return await _storage.read(key: 'auth_token');
  }

  Map<String, dynamic> _processResponse(http.Response resp) {
    final body = resp.body.isNotEmpty ? jsonDecode(resp.body) : null;
    if (resp.statusCode >= 200 && resp.statusCode < 300) {
      return {'success': true, 'data': body};
    } else {
      // try to extract message or errors
      String message = 'Unknown error';
      if (body != null) {
        if (body['msg'] != null) message = body['msg'];
        else if (body['errors'] != null) message = (body['errors'] as List).map((e) => e['msg']).join(', ');
        else if (body['message'] != null) message = body['message'];
      }
      return {'success': false, 'message': message, 'statusCode': resp.statusCode, 'body': body};
    }
  }
}
