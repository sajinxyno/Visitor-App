import 'api_service.dart';
import 'api_endpoints.dart';
import '../models/home_response.dart';
import '../models/previous_visitor.dart';
import '../models/visitor_visit.dart';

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

  Future<dynamic> walkInPunchIn({
    required Map<String, dynamic> body,
  }) async {
    final response = await _apiService.post(
      ApiEndpoints.walkInPunchIn,
      body: body,
    );

    return response;
  }

  Future<dynamic> checkOutVisitor({
    required int visitId,
    required Map<String, dynamic> body,
  }) async {
    final response = await _apiService.post(
      ApiEndpoints.checkOut(visitId),
      body: body,
    );

    return response;
  }

  Future<dynamic> addToWatchlist({
    required int visitId,
    required Map<String, dynamic> body,
  }) async {
    final response = await _apiService.post(
      ApiEndpoints.watchlist(visitId),
      body: body,
    );

    return response;
  }

  // Get previous visitors
  Future<List<PreviousVisitor>> getPreviousVisitors({
    int page = 1,
  }) async {
    final response = await _apiService.get(
      '${ApiEndpoints.previousVisitors}?page=$page',
    );

    final List visitors = response['data']['visitors'];

    return visitors
        .map((visitor) => PreviousVisitor.fromJson(visitor))
        .toList();
  }

  // Get selected visitor's visit history
  Future<Map<String, dynamic>> getVisitorVisits(
      int visitorId, {
        int page = 1,
      }) async {
    final response = await _apiService.get(
      '${ApiEndpoints.visitorVisits(visitorId)}?page=$page',
    );

    final data = response['data'];

    final visitorJson = data['visitor'];
    final visitorDetails = visitorJson != null
        ? VisitorDetails.fromJson(visitorJson)
        : null;

    final List visitsList = data['visits'] ?? [];

    return {
      'visitor': visitorDetails,
      'visits': visitsList
          .map((visit) => VisitorVisit.fromJson(visit))
          .toList(),
      'has_more': data['has_more'] ?? false,
    };
  }
}
