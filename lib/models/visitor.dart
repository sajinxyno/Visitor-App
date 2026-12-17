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
}
