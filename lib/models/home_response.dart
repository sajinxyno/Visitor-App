import 'dashboard_stats.dart';
import 'visitor.dart';

class HomeResponse {
  final DashboardStats counts;
  final List<Visitor> expectedVisitors;

  HomeResponse({
    required this.counts,
    required this.expectedVisitors,
  });

  factory HomeResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];

    return HomeResponse(
      counts: DashboardStats.fromJson(data['counts']),
      expectedVisitors: (data['expected'] as List)
          .map((visitor) => Visitor.fromExpectedJson(visitor))
          .toList(),
    );
  }
}