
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
  });

  factory VisitorVisit.fromJson(Map<String, dynamic> json) {
    return VisitorVisit(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      visitorId: json['visitor_id'] is int
          ? json['visitor_id']
          : int.parse((json['visitor_id'] ?? '0').toString()),
      visitorName: json['visitor']?['full_name'] ?? json['visitor_name'] ?? '',
      visitorCompany: json['visitor']?['company'] ?? json['visitor_company'] ?? '',
      tenantName: json['tenant']?['name'] ??
          json['tenant_name'] ??
          (json['tenant'] is String ? json['tenant'] : '') ??
          '',
      hostName: json['host_name'] ?? json['hostName'] ?? '',
      purpose: json['purpose'] ?? '',
      floor: json['floor']?.toString() ?? '',
      cardNumber: json['card_number'] ?? json['cardNumber'] ?? '',
      status: json['status'] ?? 'Completed',
      punchInTime: json['punch_in_time'] ?? json['punchInTime'] ?? '',
      expectedOutTime: json['expected_out_time'] ?? json['expectedOutTime'],
      punchOutTime: json['punch_out_time'] ?? json['punchOutTime'],
      punchInDate: json['punch_in_date'] ?? json['punchInDate'] ?? '',
      punchOutDate: json['punch_out_date'] ?? json['punchOutDate'],
      overstay: json['overstay'] == true,
      visitorType: json['visitor_type'] ?? json['visitorType'] ?? '',
      meetingRoom: json['meeting_room'] ?? json['meetingRoom'],
      receptionNote: json['reception_note'] ?? json['receptionNote'],
      idType: json['id_type'] ?? json['idType'] ?? json['visitor']?['id_type'] ?? 'National ID',
      idNumber: json['id_number'] ?? json['idNumber'] ?? json['visitor']?['id_number'] ?? json['id_no'] ?? json['card_number'] ?? json['cardNumber'] ?? '',
      phone: json['phone'] ?? json['visitor']?['phone'] ?? json['visitor']?['mobile'] ?? json['mobile'] ?? '',
    );
  }

  /// Formats punchInDate (e.g. "2026-12-18" -> "Dec 18, 2026")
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

  /// Computes time spent inside from punchInTime and punchOutTime (e.g. "10 min" or "1 h 0 min")
  String get timeInside {
    if (punchInTime.isEmpty || punchOutTime == null || punchOutTime!.isEmpty) {
      return '—';
    }
    try {
      final inParts = punchInTime.split(':');
      final outParts = punchOutTime!.split(':');
      final inMinutes = int.parse(inParts[0]) * 60 + int.parse(inParts[1]);
      final outMinutes = int.parse(outParts[0]) * 60 + int.parse(outParts[1]);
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

  /// Formats planned duration between punchInTime and expectedOutTime
  String get plannedDuration {
    if (punchInTime.isEmpty || expectedOutTime == null || expectedOutTime!.isEmpty) {
      return '—';
    }
    try {
      final inParts = punchInTime.split(':');
      final outParts = expectedOutTime!.split(':');
      final inMinutes = int.parse(inParts[0]) * 60 + int.parse(inParts[1]);
      final outMinutes = int.parse(outParts[0]) * 60 + int.parse(outParts[1]);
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

