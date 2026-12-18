
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl;

  ApiService({required this.baseUrl});

  // GET: Retrieve data
  Future<dynamic> get(String endpoint) async {
    final url = Uri.parse('$baseUrl$endpoint');

    final response = await http.get(url);

    return _handleResponse(response);
  }

  // POST: Create new data
  Future<dynamic> post(
      String endpoint, {
        required Map<String, dynamic> body,
      }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    return _handleResponse(response);
  }

  // PUT: Update existing data
  Future<dynamic> put(
      String endpoint, {
        required Map<String, dynamic> body,
      }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    final response = await http.put(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    return _handleResponse(response);
  }

  // PATCH: Partially update data
  Future<dynamic> patch(
      String endpoint, {
        required Map<String, dynamic> body,
      }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    final response = await http.patch(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    return _handleResponse(response);
  }

  // DELETE: Remove data
  Future<dynamic> delete(String endpoint) async {
    final url = Uri.parse('$baseUrl$endpoint');

    final response = await http.delete(url);

    return _handleResponse(response);
  }

  // Common response handler
  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      if (response.body.isEmpty) {
        return null;
      }

      return jsonDecode(response.body);
    } else {
      throw Exception(
        'API request failed: ${response.statusCode} - ${response.body}',
      );
    }
  }
}
