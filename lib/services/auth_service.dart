
import 'api_service.dart';
import 'api_endpoints.dart';
import 'token_storage.dart';
import 'api_service.dart';

class AuthService {
  final ApiService apiService;

  AuthService()
      : apiService = ApiService(
    baseUrl: ApiEndpoints.baseUrl,
  );

// variable for token storage
  final TokenStorage _tokenStorage = TokenStorage();

  // Auth service for Login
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
      requiresAuth: false,
    );

    return response;
  }




  // Auth service for OTP verification
  Future<dynamic> verifyOtp({
    required String email,
    required String code,
  }) async {
    final response = await apiService.post(
      ApiEndpoints.verifyOtp,
      body: {
        'email': email,
        'code': code,
      },
      requiresAuth: false,
    );

    // Get token from API response
    final token = response['token'];



    // Save token securely
    if (token != null && token.toString().isNotEmpty) {
      await _tokenStorage.saveToken(token.toString());
      ApiService.resetRedirectFlag();
    } else {
      throw Exception('Authentication token not found');
    }

    return response;

  }


  // Logout and clear saved authentication token
  Future<void> logout() async {
    await _tokenStorage.clearToken();
  }

}
