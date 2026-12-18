
import 'api_service.dart';
import 'api_endpoints.dart';

class AuthService {
  final ApiService apiService;

  AuthService()
      : apiService = ApiService(
    baseUrl: ApiEndpoints.baseUrl,
  );

  Future<dynamic> login({
    required String email,
    required String password,
  }) async {
    final response = await apiService.post(
      ApiEndpoints.login,
      body: {
        'email': email,
        'password': password,
      },
    );

    return response;
  }
}
