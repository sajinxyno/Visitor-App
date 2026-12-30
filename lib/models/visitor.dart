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
  final String idType;
  final String idNumber;
  final String phone;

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
    this.idType = 'National ID',
    this.idNumber = '',
    this.phone = '',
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
      idType: json['id_type']?.toString() ?? json['idType']?.toString() ?? 'National ID',
      idNumber: json['id_number']?.toString() ?? json['idNumber']?.toString() ?? json['badgeNumber']?.toString() ?? '',
      phone: json['phone']?.toString() ?? json['mobile']?.toString() ?? '',
    );
  }

  factory Visitor.fromExpectedJson(Map<String, dynamic> json) {
    return Visitor(
      id: json['id'].toString(),
      name: json['visitor_name'] ?? '',
      initials: '',
      company: json['visitor_company'] ?? '',
      hostName: json['host_name'] ?? '',
      floor: '',
      duration: json['expected_duration'] ?? '',
      checkInTime: '',
      badgeNumber: '',
      isOverstay: false,
      idType: json['id_type'] ?? 'National ID',
      idNumber: json['id_number'] ?? json['id_no'] ?? '',
      phone: json['phone'] ?? json['mobile'] ?? '',
    );
  }
}