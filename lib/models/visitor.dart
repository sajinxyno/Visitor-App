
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

  // Additional API details for exporting
  final String purpose;
  final String expectedAt;
  final String meetingRoom;
  final String receptionNote;
  final String visitorType;
  final String nationality;
  final String dateOfBirth;
  final String idExpiry;
  final String idDocumentName;
  final String tenantName;
  final bool requiresAccessCard;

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
    this.purpose = '',
    this.expectedAt = '',
    this.meetingRoom = '',
    this.receptionNote = '',
    this.visitorType = '',
    this.nationality = '',
    this.dateOfBirth = '',
    this.idExpiry = '',
    this.idDocumentName = '',
    this.tenantName = '',
    this.requiresAccessCard = false,
  });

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
      idType: json['id_type']?.toString() ??
          json['idType']?.toString() ?? 'National ID',
      idNumber: json['id_number']?.toString() ??
          json['idNumber']?.toString() ??
          json['badgeNumber']?.toString() ?? '',
      phone: json['phone']?.toString() ??
          json['mobile']?.toString() ?? '',
    );
  }

  factory Visitor.fromExpectedJson(Map<String, dynamic> json) {
    final tenant = json['tenant'];

    return Visitor(
      id: (json['id'] ?? '').toString(),
      name: json['visitor_name']?.toString() ?? '',
      initials: '',
      company: json['visitor_company']?.toString() ?? '',
      hostName: json['host_name']?.toString() ?? '',
      floor: '',
      duration: json['expected_duration']?.toString() ?? '',
      checkInTime: '',
      badgeNumber: '',
      isOverstay: false,
      idType: json['visitor_id_type']?.toString() ?? 'National ID',
      idNumber: '',
      phone: json['masked_mobile']?.toString() ?? '',
      purpose: json['purpose']?.toString() ?? '',
      expectedAt: json['expected_at']?.toString() ??
          json['expected_time']?.toString() ?? '',
      meetingRoom: json['meeting_room']?.toString() ?? '',
      receptionNote: json['reception_note']?.toString() ?? '',
      visitorType: json['visitor_type']?.toString() ?? '',
      nationality: json['visitor_nationality']?.toString() ?? '',
      dateOfBirth: json['visitor_date_of_birth']?.toString() ?? '',
      idExpiry: json['visitor_id_expiry']?.toString() ?? '',
      idDocumentName: json['visitor_id_document_name']?.toString() ?? '',
      tenantName: tenant is Map
          ? tenant['name']?.toString() ?? ''
          : tenant?.toString() ?? '',
      requiresAccessCard: json['requires_access_card'] == true,
    );
  }
}