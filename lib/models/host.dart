class Host {
  final int id;
  final String name;
  final bool requiresWalkInApproval;
  final String office;
  final bool requiresAccessCard;

  Host({
    required this.id,
    required this.name,
    required this.requiresWalkInApproval,
    required this.office,
    required this.requiresAccessCard,
  });

  factory Host.fromJson(Map<String, dynamic> json) {
    return Host(
      id: json['id'],
      name: json['name'] ?? '',
      requiresWalkInApproval:
      json['requires_walk_in_approval'] ?? false,
      office: json['office'] ?? '',
      requiresAccessCard:
      json['requires_access_card'] ?? false,
    );
  }
}