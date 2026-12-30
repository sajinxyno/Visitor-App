class WatchlistEntry {
  final dynamic id;
  final dynamic visitorId;
  final String visitorName;
  final String idNumber;
  final String idType;
  final String askedFor;
  final String reason;
  final String supervisor;
  final String alertedTime;
  final String waitTime;
  final String? photoUrl;
  final String status;

  const WatchlistEntry({
    required this.id,
    this.visitorId,
    required this.visitorName,
    required this.idNumber,
    required this.idType,
    required this.askedFor,
    required this.reason,
    required this.supervisor,
    required this.alertedTime,
    required this.waitTime,
    this.photoUrl,
    this.status = 'Waiting for supervisor decision',
  });

  factory WatchlistEntry.fromJson(Map<String, dynamic> json) {
    final entryDetails = json['entry_details'] is Map<String, dynamic>
        ? json['entry_details'] as Map<String, dynamic>
        : json;
    final visitorObj = entryDetails['visitor'] is Map<String, dynamic>
        ? entryDetails['visitor'] as Map<String, dynamic>
        : (json['visitor'] is Map<String, dynamic> ? json['visitor'] as Map<String, dynamic> : null);

    final rawId = json['entry_id'] ?? json['id'] ?? entryDetails['id'] ?? 1;

    final name = visitorObj?['full_name'] ??
        visitorObj?['name'] ??
        entryDetails['visitor_name'] ??
        entryDetails['name'] ??
        json['visitor_name'] ??
        json['name'] ??
        'Karim Nasser';

    final rawQid = visitorObj?['id_number'] ??
        visitorObj?['qid'] ??
        entryDetails['id_number'] ??
        json['id_number'] ??
        '279••••630';

    final rawType = visitorObj?['id_type'] ??
        entryDetails['id_type'] ??
        json['id_type'] ??
        'QID';

    final host = entryDetails['asked_for'] ??
        entryDetails['host_name'] ??
        visitorObj?['host_name'] ??
        json['asked_for'] ??
        json['host_name'] ??
        'Reem Al-Obaidli';

    final res = entryDetails['reason'] ??
        entryDetails['description'] ??
        json['reason'] ??
        json['notes'] ??
        'The ID number matches an entry on the building watchlist. Details are visible to supervisors only.';

    final sup = entryDetails['supervisor'] ??
        json['supervisor'] ??
        'Hamad Al-Naimi (security supervisor)';

    final time = entryDetails['alerted_at'] ??
        entryDetails['created_at'] ??
        json['alerted_at'] ??
        json['created_at'] ??
        '10:42';

    return WatchlistEntry(
      id: rawId,
      visitorId: json['visitor_id'] ?? entryDetails['visitor_id'],
      visitorName: name.toString(),
      idNumber: rawQid.toString(),
      idType: rawType.toString(),
      askedFor: host.toString(),
      reason: res.toString(),
      supervisor: sup.toString(),
      alertedTime: time.toString(),
      waitTime: (entryDetails['waiting_time'] ?? json['waiting_time'] ?? '4 min').toString(),
      photoUrl: visitorObj?['photo_url']?.toString() ?? json['photo_url']?.toString(),
      status: (entryDetails['status'] ?? json['status'] ?? 'Waiting for supervisor decision').toString(),
    );
  }
}
