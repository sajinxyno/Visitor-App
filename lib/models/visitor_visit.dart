
class VisitorVisit {
  final int id;
  final int visitorId;
  final String visitorName;
  final String visitorCompany;
  final String tenantName;
  final String hostName;
  final String purpose;
  final String floor;
  final String cardNumber;
  final String status;
  final String punchInTime;
  final String? expectedOutTime;
  final String? punchOutTime;
  final String punchInDate;
  final String? punchOutDate;
  final bool overstay;
  final String visitorType;
  final String? meetingRoom;
  final String? receptionNote;
  final String idType;
  final String idNumber;
  final String phone;

  // Additional API details
  final String? punchInAt;
  final String? expectedOutAt;
  final String? punchOutAt;
  final int? exitRating;
  final String? exitComment;
  final bool idCollected;
  final String? idReturnedAt;
  final String nationality;
  final String dateOfBirth;
  final String idExpiry;

  const VisitorVisit({
    required this.id,
    required this.visitorId,
    required this.visitorName,
    required this.visitorCompany,
    required this.tenantName,
    required this.hostName,
    required this.purpose,
    required this.floor,
    required this.cardNumber,
    required this.status,
    required this.punchInTime,
    this.expectedOutTime,
    this.punchOutTime,
    required this.punchInDate,
    this.punchOutDate,
    required this.overstay,
    required this.visitorType,
    this.meetingRoom,
    this.receptionNote,
    this.idType = 'National ID',
    this.idNumber = '',
    this.phone = '',
    this.punchInAt,
    this.expectedOutAt,
    this.punchOutAt,
    this.exitRating,
    this.exitComment,
    this.idCollected = false,
    this.idReturnedAt,
    this.nationality = '',
    this.dateOfBirth = '',
    this.idExpiry = '',
  });

  factory VisitorVisit.fromJson(Map<String, dynamic> json) {
    final visitor = json['visitor'] is Map
        ? json['visitor'] as Map<String, dynamic>
        : <String, dynamic>{};

    final tenant = json['tenant'];

    return VisitorVisit(
      id: int.tryParse((json['id'] ?? '0').toString()) ?? 0,

      visitorId: int.tryParse(
        (json['visitor_id'] ?? '0').toString(),
      ) ?? 0,

      visitorName: visitor['full_name']?.toString() ??
          json['visitor_name']?.toString() ?? '',

      visitorCompany: visitor['company']?.toString() ??
          json['visitor_company']?.toString() ?? '',

      tenantName: tenant is Map
          ? tenant['name']?.toString() ?? ''
          : tenant?.toString() ??
          json['tenant_name']?.toString() ?? '',

      hostName: json['host_name']?.toString() ??
          json['hostName']?.toString() ?? '',

      purpose: json['purpose']?.toString() ?? '',

      floor: json['floor']?.toString() ?? '',

      cardNumber: json['card_number']?.toString() ??
          json['cardNumber']?.toString() ?? '',

      status: json['status']?.toString() ?? 'Completed',

      punchInTime: json['punch_in_time']?.toString() ??
          json['punchInTime']?.toString() ?? '',

      expectedOutTime: json['expected_out_time']?.toString() ??
          json['expectedOutTime']?.toString(),

      punchOutTime: json['punch_out_time']?.toString() ??
          json['punchOutTime']?.toString(),

      punchInDate: json['punch_in_date']?.toString() ??
          json['punchInDate']?.toString() ?? '',

      punchOutDate: json['punch_out_date']?.toString() ??
          json['punchOutDate']?.toString(),

      overstay: json['overstay'] == true,

      visitorType: json['visitor_type']?.toString() ??
          json['visitorType']?.toString() ?? '',

      meetingRoom: json['meeting_room']?.toString() ??
          json['meetingRoom']?.toString(),

      receptionNote: json['reception_note']?.toString() ??
          json['receptionNote']?.toString(),

      idType: json['id_type']?.toString() ??
          visitor['id_type']?.toString() ?? 'National ID',

      idNumber: json['id_number']?.toString() ??
          visitor['id_number']?.toString() ??
          json['id_no']?.toString() ?? '',

      phone: json['phone']?.toString() ??
          visitor['phone']?.toString() ??
          visitor['mobile']?.toString() ??
          json['mobile']?.toString() ?? '',

      punchInAt: json['punch_in_at']?.toString(),

      expectedOutAt: json['expected_out_at']?.toString(),

      punchOutAt: json['punch_out_at']?.toString(),

      exitRating: int.tryParse(
        (json['exit_rating'] ?? '').toString(),
      ),

      exitComment: json['exit_comment']?.toString(),

      idCollected: json['id_collected'] == true,

      idReturnedAt: json['id_returned_at']?.toString(),

      nationality: visitor['nationality']?.toString() ?? '',

      dateOfBirth: visitor['date_of_birth']?.toString() ?? '',

      idExpiry: visitor['id_expiry']?.toString() ?? '',
    );
  }

  // Formats punch-in date
  String get formattedPunchInDate {
    if (punchInDate.isEmpty) return '—';

    try {
      final DateTime dt = DateTime.parse(punchInDate);

      const List<String> months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];

      return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
    } catch (_) {
      return punchInDate;
    }
  }

  // Computes time spent inside
  String get timeInside {
    if (punchInTime.isEmpty ||
        punchOutTime == null ||
        punchOutTime!.isEmpty) {
      return '—';
    }

    try {
      final inParts = punchInTime.split(':');
      final outParts = punchOutTime!.split(':');

      final inMinutes =
          int.parse(inParts[0]) * 60 + int.parse(inParts[1]);

      final outMinutes =
          int.parse(outParts[0]) * 60 + int.parse(outParts[1]);

      final diff = outMinutes - inMinutes;

      if (diff < 0) return '0 min';
      if (diff < 60) return '$diff min';

      final hours = diff ~/ 60;
      final mins = diff % 60;

      return mins > 0 ? '$hours h $mins min' : '$hours h';
    } catch (_) {
      return '—';
    }
  }

  // Formats planned duration
  String get plannedDuration {
    if (punchInTime.isEmpty ||
        expectedOutTime == null ||
        expectedOutTime!.isEmpty) {
      return '—';
    }

    try {
      final inParts = punchInTime.split(':');
      final outParts = expectedOutTime!.split(':');

      final inMinutes =
          int.parse(inParts[0]) * 60 + int.parse(inParts[1]);

      final outMinutes =
          int.parse(outParts[0]) * 60 + int.parse(outParts[1]);

      final diff = outMinutes - inMinutes;

      if (diff <= 0) return '—';

      final hours = diff ~/ 60;
      final mins = diff % 60;

      return mins > 0 ? '$hours h $mins min' : '$hours h 0 min';
    } catch (_) {
      return '—';
    }
  }
}
