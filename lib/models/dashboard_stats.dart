class DashboardStats {
  final int insideNow;
  final int expected;
  final int cardsAtDesk;
  final int overstays;

  const DashboardStats({
    required this.insideNow,
    required this.expected,
    required this.cardsAtDesk,
    required this.overstays,
  });
  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      insideNow: json['inside'] ?? 0,
      expected: json['expected'] ?? 0,
      cardsAtDesk: json['available_cards'] ?? 0,
      overstays: json['overstays'] ?? 0,
    );
  }
}
