class IdExtractedData {
  final String? fullNameEnglish;
  final String? fullNameArabic;
  final String? idNumber;
  final String? nationality;
  final String? dateOfBirth;
  final String? expiryDate;

  const IdExtractedData({
    this.fullNameEnglish,
    this.fullNameArabic,
    this.idNumber,
    this.nationality,
    this.dateOfBirth,
    this.expiryDate,
  });

  bool get isEmpty =>
      (fullNameEnglish == null || fullNameEnglish!.isEmpty) &&
      (fullNameArabic == null || fullNameArabic!.isEmpty) &&
      (idNumber == null || idNumber!.isEmpty) &&
      (nationality == null || nationality!.isEmpty) &&
      (dateOfBirth == null || dateOfBirth!.isEmpty) &&
      (expiryDate == null || expiryDate!.isEmpty);

  bool get isNotEmpty => !isEmpty;
}

class IdTextParser {
  static IdExtractedData parse(String text) {
    if (text.trim().isEmpty) {
      return const IdExtractedData();
    }

    // 1. Convert Arabic and Persian numerals to ASCII digits
    final normalizedText = _normalizeDigits(text);

    final rawLines = normalizedText
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();

    // 2. Try MRZ (Passport) parsing first if MRZ format is present
    final mrzData = _parsePassportMrz(rawLines);

    String? idNumber = mrzData?.idNumber ?? _findIdNumber(rawLines);
    String? dateOfBirth = mrzData?.dateOfBirth ?? _findDateOfBirth(rawLines);
    String? expiryDate = mrzData?.expiryDate ?? _findExpiryDate(rawLines);
    String? nationality = mrzData?.nationality ?? _findNationality(rawLines);
    String? fullNameEn = mrzData?.fullNameEnglish ?? _findFullNameEnglish(rawLines);
    String? fullNameAr = _findFullNameArabic(rawLines);

    // QID Fallback: 11-digit number starting with 2 or 3
    if (idNumber == null || idNumber.isEmpty) {
      idNumber = _findQidFallback(normalizedText);
    }

    return IdExtractedData(
      fullNameEnglish: _sanitizeName(fullNameEn, isArabic: false),
      fullNameArabic: _sanitizeName(fullNameAr, isArabic: true),
      idNumber: _sanitizeIdNumber(idNumber),
      nationality: _sanitizeNationality(nationality),
      dateOfBirth: _sanitizeDate(dateOfBirth),
      expiryDate: _sanitizeDate(expiryDate),
    );
  }

  /// Converts Arabic (٠-٩) and Persian (۰-۹) digits to standard ASCII digits (0-9).
  static String _normalizeDigits(String input) {
    const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
    const persianDigits = '۰۱۲۳۴۵۶۷۸۹';
    final buffer = StringBuffer();
    for (int i = 0; i < input.length; i++) {
      final char = input[i];
      final aIndex = arabicDigits.indexOf(char);
      if (aIndex != -1) {
        buffer.write(aIndex);
        continue;
      }
      final pIndex = persianDigits.indexOf(char);
      if (pIndex != -1) {
        buffer.write(pIndex);
        continue;
      }
      buffer.write(char);
    }
    return buffer.toString();
  }

  /// Finds a labeled value either on the same line or on the subsequent line.
  static String? _findLabeledValue(List<String> lines, List<String> labels) {
    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];
      for (final label in labels) {
        final lowerLine = line.toLowerCase();
        final lowerLabel = label.toLowerCase();

        // Check same line match: Label[:\-:：\s]+Value
        final pattern = RegExp(
          r'^\s*' + RegExp.escape(label) + r'\s*[:：-]?\s*(.+)$',
          caseSensitive: false,
        );
        final match = pattern.firstMatch(line);

        if (match != null) {
          final val = match.group(1)?.trim();
          if (val != null && val.isNotEmpty && !_isKeywordLabel(val)) {
            return val;
          }
        }

        // Separate line match: current line matches label, next line contains value
        if (lowerLine == lowerLabel ||
            lowerLine == '$lowerLabel:' ||
            lowerLine == '$lowerLabel-') {
          if (i + 1 < lines.length) {
            final nextLine = lines[i + 1].trim();
            if (nextLine.isNotEmpty && !_isKeywordLabel(nextLine)) {
              return nextLine;
            }
          }
        }
      }
    }
    return null;
  }

  static bool _isKeywordLabel(String val) {
    final lower = val.toLowerCase().trim();
    const keywords = [
      'full name', 'name', 'id number', 'id no', 'qid', 'national id',
      'passport number', 'passport no', 'nationality', 'date of birth',
      'dob', 'expiry date', 'expiration date', 'date of expiry',
      'الاسم', 'الاسم الكامل', 'رقم الهوية', 'الجنسية', 'تاريخ الميلاد',
      'تاريخ الانتهاء'
    ];
    return keywords.contains(lower);
  }

  static String? _findIdNumber(List<String> lines) {
    final value = _findLabeledValue(lines, [
      'QID',
      'QID No',
      'ID Number',
      'ID No',
      'ID Card No',
      'National ID',
      'Civil ID',
      'Emirates ID',
      'Passport Number',
      'Passport No',
      'Licence No',
      'License No',
      'Document No',
      'Personal No',
      'رقم الهوية',
      'رقم البطاقة',
      'رقم الجواز',
      'رقم الرخصة',
      'رقم رخصة القيادة',
      'الرقم الشخصي',
      'الرقم المدني',
    ]);

    if (value != null && value.isNotEmpty) {
      return value;
    }

    // Alphanumeric standalone ID regex (e.g. QID 11 digits, Passport 8-9 chars)
    for (final line in lines) {
      final qidMatch = RegExp(r'\b[23]\d{2}[\s.-]?\d{4}[\s.-]?\d{4}\b').firstMatch(line);
      if (qidMatch != null) {
        return qidMatch.group(0);
      }
    }

    return null;
  }

  static String? _findQidFallback(String text) {
    final match = RegExp(r'\b[23]\d{2}[\s.-]?\d{4}[\s.-]?\d{4}\b').firstMatch(text);
    if (match != null) {
      return match.group(0)?.replaceAll(RegExp(r'[\s.-]'), '');
    }
    final rawMatch = RegExp(r'\b[23]\d{10}\b').firstMatch(text);
    return rawMatch?.group(0);
  }

  static String? _findDateOfBirth(List<String> lines) {
    final val = _findLabeledValue(lines, [
      'Date of Birth',
      'DOB',
      'Birth Date',
      'Date Birth',
      'تاريخ الميلاد',
      'الميلاد',
    ]);

    if (val != null) {
      final extractedDate = _extractDatePattern(val);
      if (extractedDate != null) return extractedDate;
    }

    // Search lines for standalone date patterns
    for (final line in lines) {
      if (line.toLowerCase().contains('birth') ||
          line.contains('الميلاد') ||
          line.toLowerCase().contains('dob')) {
        final dateStr = _extractDatePattern(line);
        if (dateStr != null) return dateStr;
      }
    }

    return null;
  }

  static String? _findExpiryDate(List<String> lines) {
    final val = _findLabeledValue(lines, [
      'Expiry Date',
      'Expiration Date',
      'Date of Expiry',
      'Exp Date',
      'Valid Until',
      'Expiry',
      'تاريخ الانتهاء',
      'تاريخ الصلاحية',
      'تاريخ انتهاء الصلاحية',
      'ينتهي في',
    ]);

    if (val != null) {
      final extractedDate = _extractDatePattern(val);
      if (extractedDate != null) return extractedDate;
    }

    for (final line in lines) {
      if (line.toLowerCase().contains('exp') ||
          line.contains('الانتهاء') ||
          line.contains('الصلاحية')) {
        final dateStr = _extractDatePattern(line);
        if (dateStr != null) return dateStr;
      }
    }

    return null;
  }

  static String? _findNationality(List<String> lines) {
    final val = _findLabeledValue(lines, [
      'Nationality',
      'Country',
      'Country of Citizenship',
      'State',
      'الجنسية',
      'بلد الجنسية',
    ]);

    if (val != null && val.isNotEmpty) {
      return val;
    }

    // Common nationality keywords in region
    const countries = [
      'QATAR', 'QATARI', 'SAUDI ARABIA', 'SAUDI', 'UNITED ARAB EMIRATES', 'UAE',
      'KUWAIT', 'KUWAITI', 'OMAN', 'OMANI', 'BAHRAIN', 'BAHRAINI',
      'EGYPT', 'EGYPTIAN', 'JORDAN', 'JORDANIAN', 'INDIA', 'INDIAN',
      'PAKISTAN', 'PAKISTANI', 'PHILIPPINES', 'PHILIPPINE',
      'قطر', 'قطري', 'السعودية', 'سعودي', 'الإمارات', 'إماراتي',
      'الكويت', 'كويتي', 'عمان', 'عماني', 'البحرين', 'بحريني',
      'مصر', 'مصري', 'الأردن', 'أردني', 'الهند', 'هندي'
    ];

    for (final line in lines) {
      final upper = line.toUpperCase();
      for (final country in countries) {
        if (upper.contains(country)) {
          return country;
        }
      }
    }

    return null;
  }

  static String? _findFullNameEnglish(List<String> lines) {
    final val = _findLabeledValue(lines, [
      'Full Name',
      'Name',
      'Given Names',
      'Surname',
      'Name of Holder',
      'Holder Name',
    ]);

    if (val != null && _isEnglishText(val)) {
      return val;
    }

    // Fallback: Line containing only English alphabet characters (2+ words)
    for (final line in lines) {
      if (_isEnglishText(line) && line.split(' ').length >= 2) {
        final lower = line.toLowerCase();
        if (!lower.contains('state of qatar') &&
            !lower.contains('identity card') &&
            !lower.contains('driving license') &&
            !lower.contains('passport') &&
            !lower.contains('nationality')) {
          return line;
        }
      }
    }

    return null;
  }

  static String? _findFullNameArabic(List<String> lines) {
    final val = _findLabeledValue(lines, [
      'الاسم الكامل',
      'الاسم',
      'اسم حامل البطاقة',
      'الاسم الثلاثي',
    ]);

    if (val != null && _isArabicText(val)) {
      return val;
    }

    for (final line in lines) {
      if (_isArabicText(line) && line.split(' ').length >= 2) {
        if (!line.contains('دولة قطر') &&
            !line.contains('بطاقة شخصية') &&
            !line.contains('رخصة قيادة') &&
            !line.contains('جواز سفر')) {
          return line;
        }
      }
    }

    return null;
  }

  /// Parses Passport MRZ (Machine Readable Zone) lines if present.
  static IdExtractedData? _parsePassportMrz(List<String> lines) {
    try {
      final mrzLines = lines
          .where((l) => l.contains('<') && l.length >= 30)
          .toList();

      if (mrzLines.length >= 2) {
        final line1 = mrzLines[0];
        final line2 = mrzLines[1];

        String? passportNum;
        String? nationality;
        String? dob;
        String? expiry;
        String? name;

        // Line 1: P<QATAL_KUWARI<<AHMED<<<<<<<<<<<<<<<<<<<
        if (line1.startsWith('P') || line1.contains('<')) {
          final cleanLine1 = line1.replaceAll(' ', '');
          if (cleanLine1.length >= 5) {
            final namePart = cleanLine1.substring(5).replaceAll('<', ' ').trim();
            final nameWords = namePart.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
            if (nameWords.isNotEmpty) {
              name = nameWords.join(' ');
            }
          }
        }

        // Line 2: A12345678<3QAT8406148M2803025<<<<<<<<<<<<<<02
        final cleanLine2 = line2.replaceAll(' ', '');
        if (cleanLine2.length >= 27) {
          // Passport Number (first 9 chars)
          passportNum = cleanLine2.substring(0, 9).replaceAll('<', '');

          // Nationality (chars 10-12)
          nationality = cleanLine2.substring(10, 13).replaceAll('<', '');
          if (nationality == 'QAT') nationality = 'Qatar';

          // DOB (YYMMDD at chars 13-19)
          final dobRaw = cleanLine2.substring(13, 19);
          dob = _formatMrzDate(dobRaw, isBirth: true);

          // Expiry (YYMMDD at chars 21-27)
          final expRaw = cleanLine2.substring(21, 27);
          expiry = _formatMrzDate(expRaw, isBirth: false);
        }

        if (passportNum != null && passportNum.isNotEmpty) {
          return IdExtractedData(
            fullNameEnglish: name,
            idNumber: passportNum,
            nationality: nationality,
            dateOfBirth: dob,
            expiryDate: expiry,
          );
        }
      }
    } catch (_) {
      // Ignore MRZ parse errors and fallback to label parsing
    }
    return null;
  }

  static String? _formatMrzDate(String yymmdd, {required bool isBirth}) {
    if (yymmdd.length != 6 || !RegExp(r'^\d+$').hasMatch(yymmdd)) return null;
    final yy = int.tryParse(yymmdd.substring(0, 2));
    final mm = yymmdd.substring(2, 4);
    final dd = yymmdd.substring(4, 6);

    if (yy == null) return null;
    final currentYearShort = DateTime.now().year % 100;
    int fullYear;
    if (isBirth) {
      fullYear = (yy > currentYearShort) ? 1900 + yy : 2000 + yy;
    } else {
      fullYear = (yy <= currentYearShort + 50) ? 2000 + yy : 1900 + yy;
    }

    return '$dd/$mm/$fullYear';
  }

  static String? _extractDatePattern(String text) {
    // Match DD/MM/YYYY, DD-MM-YYYY, YYYY/MM/DD, DD.MM.YYYY
    final dmyMatch = RegExp(r'\b(\d{1,2})[/.-](\d{1,2})[/.-](\d{2,4})\b').firstMatch(text);
    if (dmyMatch != null) {
      final p1 = dmyMatch.group(1)!.padLeft(2, '0');
      final p2 = dmyMatch.group(2)!.padLeft(2, '0');
      var p3 = dmyMatch.group(3)!;
      if (p3.length == 2) {
        final yr = int.parse(p3);
        p3 = (yr > 50 ? '19' : '20') + p3;
      }
      return '$p1/$p2/$p3';
    }

    final ymdMatch = RegExp(r'\b(\d{4})[/.-](\d{1,2})[/.-](\d{1,2})\b').firstMatch(text);
    if (ymdMatch != null) {
      final y = ymdMatch.group(1)!;
      final m = ymdMatch.group(2)!.padLeft(2, '0');
      final d = ymdMatch.group(3)!.padLeft(2, '0');
      return '$d/$m/$y';
    }

    return null;
  }

  static bool _isEnglishText(String str) {
    return RegExp(r'^[a-zA-Z\s.-]+$').hasMatch(str.trim()) && str.trim().length >= 3;
  }

  static bool _isArabicText(String str) {
    return RegExp(r'^[\u0600-\u06FF\s.-]+$').hasMatch(str.trim()) && str.trim().length >= 3;
  }

  static String? _sanitize(String? val) {
    if (val == null) return null;
    final trimmed = val.trim();
    if (trimmed.isEmpty || _isKeywordLabel(trimmed)) return null;
    return trimmed;
  }

  static String? _sanitizeName(String? val, {required bool isArabic}) {
    final sanitized = _sanitize(val);
    if (sanitized == null) return null;
    if (sanitized.length < 2) return null;
    return sanitized;
  }

  static String? _sanitizeIdNumber(String? val) {
    if (val == null) return null;
    final cleaned = val.replaceAll(RegExp(r'[^\w-]'), '').trim();
    if (cleaned.length < 5) return null;
    return cleaned;
  }

  static String? _sanitizeNationality(String? val) {
    final sanitized = _sanitize(val);
    if (sanitized == null) return null;
    if (sanitized.toUpperCase() == 'QAT') return 'Qatar';
    return sanitized;
  }

  static String? _sanitizeDate(String? val) {
    if (val == null) return null;
    final dateStr = _extractDatePattern(val);
    if (dateStr == null) return null;
    final parts = dateStr.split('/');
    if (parts.length == 3) {
      final day = int.tryParse(parts[0]);
      final month = int.tryParse(parts[1]);
      final year = int.tryParse(parts[2]);
      if (day != null && month != null && year != null) {
        if (day >= 1 && day <= 31 && month >= 1 && month <= 12 && year >= 1900 && year <= 2100) {
          return dateStr;
        }
      }
    }
    return null;
  }
}
