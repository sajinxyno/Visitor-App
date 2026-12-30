
class ExportVisitor {
  final String category;
  final String visitorName;
  final String company;
  final String hostName;
  final String purpose;
  final String idType;
  final String idNumber;
  final String phone;
  final String cardNumber;
  final String status;
  final String visitDate;
  final String visitTime;
  final String expectedOutTime;
  final String punchOutTime;
  final String floor;
  final String tenantName;
  final String meetingRoom;
  final String receptionNote;
  final String visitorType;
  final String duration;
  final String nationality;
  final String dateOfBirth;
  final String idExpiry;
  final String exitRating;
  final String exitComment;
  final String idCollectionStatus;

  const ExportVisitor({
    required this.category,
    required this.visitorName,
    this.company = '',
    this.hostName = '',
    this.purpose = '',
    this.idType = '',
    this.idNumber = '',
    this.phone = '',
    this.cardNumber = '',
    this.status = '',
    this.visitDate = '',
    this.visitTime = '',
    this.expectedOutTime = '',
    this.punchOutTime = '',
    this.floor = '',
    this.tenantName = '',
    this.meetingRoom = '',
    this.receptionNote = '',
    this.visitorType = '',
    this.duration = '',
    this.nationality = '',
    this.dateOfBirth = '',
    this.idExpiry = '',
    this.exitRating = '',
    this.exitComment = '',
    this.idCollectionStatus = '',
  });

  List<String> toRow() {
    return [
      category,
      visitorName,
      company,
      hostName,
      purpose,
      visitorType,
      idType,
      idNumber,
      phone,
      nationality,
      dateOfBirth,
      idExpiry,
      cardNumber,
      status,
      visitDate,
      visitTime,
      expectedOutTime,
      punchOutTime,
      duration,
      floor,
      tenantName,
      meetingRoom,
      receptionNote,
      exitRating,
      exitComment,
      idCollectionStatus,
    ];
  }

  static const List<String> headers = [
    'Category',
    'Visitor Name',
    'Company',
    'Host',
    'Purpose',
    'Visitor Type',
    'ID Type',
    'ID Number',
    'Phone',
    'Nationality',
    'Date of Birth',
    'ID Expiry',
    'Card Number',
    'Status',
    'Visit Date',
    'Check-in Time',
    'Expected Check-out',
    'Check-out Time',
    'Duration',
    'Floor',
    'Tenant',
    'Meeting Room',
    'Reception Note',
    'Exit Rating',
    'Exit Comment',
    'ID Collection Status',
  ];
}