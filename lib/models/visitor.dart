class Visitor {
  final String id;
  final String name;
  final String initials;
  final String company;
  final String hostName;
  final String floor;
  final String duration;
  final String checkInTime;
  final String badgeNumber;
  final bool isOverstay;

  const Visitor({
    required this.id,
    required this.name,
    required this.initials,
    required this.company,
    required this.hostName,
    required this.floor,
    required this.duration,
    required this.checkInTime,
    required this.badgeNumber,
    this.isOverstay = false,
  });

  // Convert API JSON into a Visitor object
  factory Visitor.fromJson(Map<String, dynamic> json) {
    return Visitor(
      id: (json['id'] ?? '').toString(),
      name: json['name']?.toString() ?? '',
      initials: json['initials']?.toString() ?? '',
      company: json['company']?.toString() ?? '',
      hostName: json['hostName']?.toString() ?? '',
      floor: json['floor']?.toString() ?? '',
      duration: json['duration']?.toString() ?? '',
      checkInTime: json['checkInTime']?.toString() ?? '',
      badgeNumber: json['badgeNumber']?.toString() ?? '',
      isOverstay: json['isOverstay'] == true,
    );
  }
}