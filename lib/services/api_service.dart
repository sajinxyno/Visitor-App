
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'token_storage.dart';
import 'package:flutter/material.dart';
import 'package:visitor_app/main.dart';
import 'package:visitor_app/screens/login_screen.dart';

class ApiService {
  final String baseUrl;
  final TokenStorage _tokenStorage = TokenStorage();
  static bool _isRedirecting = false;
  static void resetRedirectFlag() {
    _isRedirecting = false;
  }

  ApiService({required this.baseUrl});

  //  header creation added token with bearer

  Future<Map<String, String>> _buildHeaders({
    bool requiresAuth = true,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
    };

    if (requiresAuth) {
      final token = await _tokenStorage.getToken();
      print('TOKEN EXISTS: ${token != null && token.isNotEmpty}');

      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }





  // GET: Retrieve data
  Future<dynamic> get(
      String endpoint, {
        bool requiresAuth = true,
      }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    final headers = await _buildHeaders(
      requiresAuth: requiresAuth,
    );

    final response = await http.get(
      url,
      headers: headers,
    );

    return await _handleResponse(
      response,
      requiresAuth: requiresAuth,
    );
  }



  // POST: Create new data
  Future<dynamic> post(
      String endpoint, {
        required Map<String, dynamic> body,
        bool requiresAuth = true,
      }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    final headers = await _buildHeaders(
      requiresAuth: requiresAuth,
    );

    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(body),
    );

    return await _handleResponse(
      response,
      requiresAuth: requiresAuth,
    );
  }



  // PUT: Update existing data
  Future<dynamic> put(
      String endpoint, {
        required Map<String, dynamic> body,
        bool requiresAuth = true,
      }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    final headers = await _buildHeaders(
      requiresAuth: requiresAuth,
    );

    final response = await http.put(
      url,
      headers: headers,
      body: jsonEncode(body),
    );

    return await _handleResponse(
      response,
      requiresAuth: requiresAuth,
    );
  }




  // PATCH: Partially update data
  Future<dynamic> patch(
      String endpoint, {
        required Map<String, dynamic> body,
        bool requiresAuth = true,
      }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    final headers = await _buildHeaders(
      requiresAuth: requiresAuth,
    );

    final response = await http.patch(
      url,
      headers: headers,
      body: jsonEncode(body),
    );

    return await _handleResponse(
      response,
      requiresAuth: requiresAuth,
    );
  }



  // DELETE: Remove data
  Future<dynamic> delete(
      String endpoint, {
        bool requiresAuth = true,
      }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    final headers = await _buildHeaders(
      requiresAuth: requiresAuth,
    );

    final response = await http.delete(
      url,
      headers: headers,
    );

    return await _handleResponse(
      response,
      requiresAuth: requiresAuth,
    );
  }



  // Common response handler
  Future<dynamic> _handleResponse(
      http.Response response, {
        bool requiresAuth = true,
      }) async {
    if (response.statusCode == 401 && requiresAuth) {
      await _tokenStorage.clearToken();

      if (!_isRedirecting) {
        _isRedirecting = true;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          navigatorKey.currentState?.pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (context) => const LoginScreen(),
            ),
            (route) => false,
          );
        });
      }

      throw Exception(
        'Session expired. Please login again.',
      );
    }

    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      if (response.body.isEmpty) {
        return null;
      }

      return jsonDecode(response.body);
    }

    throw Exception(
      'API request failed: ${response.statusCode} - ${response.body}',
    );
  }



}
