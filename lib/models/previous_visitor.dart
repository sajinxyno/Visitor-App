
class PreviousVisitor {
  final int id;
  final String fullName;
  final String? company;
  final String lastVisitDate;
  final String idType;
  final String idNumber;
  final String phone;

  const PreviousVisitor({
    required this.id,
    required this.fullName,
    this.company,
    required this.lastVisitDate,
    this.idType = 'National ID',
    this.idNumber = '',
    this.phone = '',
  });

  factory PreviousVisitor.fromJson(Map<String, dynamic> json) {
    return PreviousVisitor(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      fullName: json['full_name'] ?? json['fullName'] ?? '',
      company: json['company'],
      lastVisitDate: json['last_visit_date'] ?? json['lastVisitDate'] ?? '',
      idType: json['id_type'] ?? json['idType'] ?? 'National ID',
      idNumber: json['id_number'] ?? json['idNumber'] ?? json['masked_id'] ?? '',
      phone: json['phone'] ?? json['mobile'] ?? '',
    );
  }

  /// Extracts initials from full name (e.g. "SHAJEER MUHAMMED" -> "SM")
  String get initials {
    final trimmed = fullName.trim();
    if (trimmed.isEmpty) return '';
    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length.clamp(0, 2)).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  /// Checks if company is present and non-empty
  bool get hasCompany => company != null && company!.trim().isNotEmpty;

  /// Formats YYYY-MM-DD date into a readable string (e.g. "18 Dec 2026")
  String get formattedLastVisitDate {
    if (lastVisitDate.isEmpty) return '—';
    try {
      final DateTime dt = DateTime.parse(lastVisitDate);
      const List<String> months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
    } catch (_) {
      return lastVisitDate;
    }
  }
}

/// Model representing detailed profile information for a visitor
class VisitorDetails {
  final int id;
  final String fullName;
  final String? company;
  final String? idType;
  final String? nationality;
  final String? maskedId;
  final String? dateOfBirth;
  final String? idExpiry;

  const VisitorDetails({
    required this.id,
    required this.fullName,
    this.company,
    this.idType,
    this.nationality,
    this.maskedId,
    this.dateOfBirth,
    this.idExpiry,
  });

  factory VisitorDetails.fromJson(Map<String, dynamic> json) {
    return VisitorDetails(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      fullName: json['full_name'] ?? json['fullName'] ?? '',
      company: json['company'],
      idType: json['id_type'] ?? json['idType'],
      nationality: json['nationality'],
      maskedId: json['masked_id'] ?? json['maskedId'],
      dateOfBirth: json['date_of_birth'] ?? json['dateOfBirth'],
      idExpiry: json['id_expiry'] ?? json['idExpiry'],
    );
  }

  String get initials {
    final trimmed = fullName.trim();
    if (trimmed.isEmpty) return '';
    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length.clamp(0, 2)).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  /// Formats date of birth (e.g. "1990-06-16" -> "Jun 16, 1990")
  String get formattedDob {
    if (dateOfBirth == null || dateOfBirth!.isEmpty) return '—';
    try {
      final DateTime dt = DateTime.parse(dateOfBirth!);
      const List<String> months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
    } catch (_) {
      return dateOfBirth!;
    }
  }

  /// Formats expiry date (e.g. "2027-01-30" -> "Jan 30, 2027")
  String get formattedExpiry {
    if (idExpiry == null || idExpiry!.isEmpty) return '—';
    try {
      final DateTime dt = DateTime.parse(idExpiry!);
      const List<String> months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
    } catch (_) {
      return idExpiry!;
    }
  }
}


