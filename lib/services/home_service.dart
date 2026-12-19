import 'api_service.dart';
import 'api_endpoints.dart';
import '../models/home_response.dart';

class HomeService {
  final ApiService _apiService = ApiService(
    baseUrl: ApiEndpoints.baseUrl,
  );

  Future<HomeResponse> getHomeData() async {
    final response = await _apiService.get(
      ApiEndpoints.receptionHome,
    );

    return HomeResponse.fromJson(response);
  }
}