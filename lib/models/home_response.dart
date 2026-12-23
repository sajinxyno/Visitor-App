import 'dashboard_stats.dart';
import 'visitor.dart';
import 'host.dart';
import 'visitor_visit.dart';

class HomeResponse {
  final DashboardStats counts;
  final List<Visitor> expectedVisitors;
  final List<VisitorVisit> insideVisitors;
  final List<Host> hosts;
  final List<String> cards;

  HomeResponse({
    required this.counts,
    required this.expectedVisitors,
    required this.insideVisitors,
    required this.hosts,
    required this.cards,
  });

  factory HomeResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];

    return HomeResponse(
      counts: DashboardStats.fromJson(data['counts']),
      expectedVisitors: (data['expected'] as List)
          .map((visitor) => Visitor.fromExpectedJson(visitor))
          .toList(),
      insideVisitors: (data['inside'] as List)
          .map((visitor) => VisitorVisit.fromJson(visitor))
          .toList(),

      hosts: (data['hosts'] as List)
          .map((host) => Host.fromJson(host))
          .toList(),
      cards: List<String>.from(data['cards'] ?? []),
    );

  }
}