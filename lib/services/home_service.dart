import 'api_service.dart';
import 'api_endpoints.dart';
import '../models/home_response.dart';
import '../models/previous_visitor.dart';
import '../models/visitor_visit.dart';
import '../models/watchlist_entry.dart';
import 'package:flutter/material.dart';

class HomeService {
  final ApiService _apiService = ApiService(
    baseUrl: ApiEndpoints.baseUrl,
  );

  Future<HomeResponse> getHomeData() async {
    final response = await _apiService.get(
      ApiEndpoints.receptionHome,
    );
    final data = response['data'] as Map<String, dynamic>;

    debugPrint('HOME DATA KEYS: ${data.keys.toList()}');

    debugPrint(
      'EXPECTED COUNT: ${(data['expected'] as List?)?.length ?? 0}',
    );

    debugPrint(
      'INSIDE COUNT: ${(data['inside'] as List?)?.length ?? 0}',
    );

    debugPrint(
      'EXPECTED FIELD NAMES: ${(data['expected'] as List?)?.isNotEmpty == true ? (data['expected'][0] as Map).keys.toList() : []}',
    );

    debugPrint(
      'INSIDE FIELD NAMES: ${(data['inside'] as List?)?.isNotEmpty == true ? (data['inside'][0] as Map).keys.toList() : []}',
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

  // Fetch watchlist entries
  Future<List<WatchlistEntry>> getWatchlist({
    int page = 1,
  }) async {
    final response = await _apiService.get(
      '${ApiEndpoints.getWatchlist}?include=entry_details&page=$page',
    );

    debugPrint('WATCHLIST API RESPONSE: $response');

    List entries = [];
    if (response is Map<String, dynamic>) {
      if (response['data'] != null) {
        if (response['data'] is List) {
          entries = response['data'];
        } else if (response['data'] is Map && response['data']['watchlist'] is List) {
          entries = response['data']['watchlist'];
        } else if (response['data'] is Map && response['data']['entries'] is List) {
          entries = response['data']['entries'];
        }
      } else if (response['watchlist'] is List) {
        entries = response['watchlist'];
      }
    } else if (response is List) {
      entries = response;
    }

    return entries
        .map((json) => WatchlistEntry.fromJson(json))
        .toList();
  }

  // Delete watchlist entry by entry_id
  Future<dynamic> deleteWatchlistEntry(dynamic entryId) async {
    final response = await _apiService.delete(
      ApiEndpoints.deleteWatchlistEntry(entryId),
    );
    return response;
  }

  // Get previous visitors
  Future<List<PreviousVisitor>> getPreviousVisitors({
    int page = 1,
  }) async {
    final response = await _apiService.get(



      '${ApiEndpoints.previousVisitors}?page=$page&include=visitor_identity',


    );
    debugPrint('PAGINATION DATA: ${response['data']}');

    print('FULL PREVIOUS VISITORS RESPONSE: $response');

    final List visitors = response['data']['visitors'] ?? [];
    print('PREVIOUS VISITORS API CALLED');

    print('TOTAL VISITORS: ${visitors.length}');
    print('RAW VISITOR DATA: $visitors');

    return visitors
        .map((visitor) => PreviousVisitor.fromJson(visitor))
        .toList();
  }



  Future<List<PreviousVisitor>> getAllPreviousVisitors() async {
    final List<PreviousVisitor> allVisitors = [];

    int page = 1;
    bool hasMore = true;

    while (hasMore) {
      final response = await _apiService.get(
        '${ApiEndpoints.previousVisitors}?page=$page&include=visitor_identity',
      );

      final data = response['data'] as Map<String, dynamic>;

      final List visitors = data['visitors'] ?? [];

      allVisitors.addAll(
        visitors.map(
              (visitor) => PreviousVisitor.fromJson(visitor),
        ),
      );

      hasMore = data['has_more'] == true;
      page++;

      // Safety check to prevent an endless pagination loop.
      if (page > 1000) {
        throw Exception('Previous visitor pagination limit exceeded.');
      }
    }

    return allVisitors;
  }


  // Get selected visitor's visit history
  Future<Map<String, dynamic>> getVisitorVisits(
      int visitorId, {
        int page = 1,
      }) async {
    final response = await _apiService.get(
      '${ApiEndpoints.visitorVisits(visitorId)}?page=$page&include=visitor_identity',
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
