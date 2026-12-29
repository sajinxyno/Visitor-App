import '../models/automatic_check.dart';
import '../models/dashboard_stats.dart';
import '../models/previous_visitor.dart';
import '../models/staff.dart';
import '../models/visitor.dart';
import '../models/visitor_visit.dart';
import 'visitor_data.dart';

class DummyData {
  DummyData._();

  // Header & Staff Data
  static const String receptionTitle = 'Reception';
  static const String deskLocation = 'Test Building';
  static const String currentTime = '13:30';
  static const String currentDate = '12/23/2026';

  static const Staff currentStaff = Staff(
    name: 'Test Reception lead',
    initials: 'TR',
    shift: 'Reception lead',
  );

  // Dashboard Statistics
  static const DashboardStats dashboardStats = DashboardStats(
    insideNow: 5,
    expected: 2,
    cardsAtDesk: 5,
    overstays: 1,
  );

  // Default Inside Visitors matching reference image
  static List<VisitorVisit> get defaultInsideVisitors => const [
    VisitorVisit(
      id: 101,
      visitorId: 1,
      visitorName: 'Arun Sample',
      visitorCompany: 'Test Office',
      tenantName: 'Test Office',
      hostName: 'Test Host',
      purpose: 'Training',
      floor: 'Fl 1',
      cardNumber: '3232344R534',
      status: 'Inside',
      punchInTime: '22:52',
      punchInDate: '2026-12-23',
      overstay: false,
      visitorType: 'Walk-in',
      idType: 'National ID',
      idNumber: '3232344R534',
      phone: '+12025550105',
    ),
    VisitorVisit(
      id: 102,
      visitorId: 2,
      visitorName: 'Nora Example',
      visitorCompany: 'Test Office',
      tenantName: 'Test Office',
      hostName: 'Test Host',
      purpose: 'Training',
      floor: 'Fl 1',
      cardNumber: '2344343434',
      status: 'Inside',
      punchInTime: '22:52',
      punchInDate: '2026-12-23',
      overstay: false,
      visitorType: 'Walk-in',
      idType: 'National ID',
      idNumber: '2344343434',
      phone: '+12025550104',
    ),
    VisitorVisit(
      id: 103,
      visitorId: 3,
      visitorName: 'Ron',
      visitorCompany: 'Test Office',
      tenantName: 'Test Office',
      hostName: 'Test Host',
      purpose: 'Interview',
      floor: 'Fl 2',
      cardNumber: '30145678901',
      status: 'Inside',
      punchInTime: '21:42',
      punchInDate: '2026-12-23',
      overstay: false,
      visitorType: 'Walk-in',
      idType: 'National ID',
      idNumber: '30145678901',
      phone: '87121245',
    ),
    VisitorVisit(
      id: 104,
      visitorId: 4,
      visitorName: 'MOHAMED MOHAMED ALI ACH K K',
      visitorCompany: 'Xynosoft',
      tenantName: 'Xynosoft',
      hostName: 'Sajin',
      purpose: 'Project meeting',
      floor: 'Fl 3',
      cardNumber: 'DOD0000',
      status: 'Inside',
      punchInTime: '13:41',
      punchInDate: '2026-12-23',
      overstay: false,
      visitorType: 'Walk-in',
      idType: 'National ID',
      idNumber: 'DOD0000',
      phone: '',
    ),
    VisitorVisit(
      id: 105,
      visitorId: 5,
      visitorName: 'Sunitha',
      visitorCompany: 'Test Office',
      tenantName: 'Test Office',
      hostName: 'Test Host',
      purpose: 'Other',
      floor: 'Fl 1',
      cardNumber: '71100001171',
      status: 'Inside',
      punchInTime: '13:30',
      punchInDate: '2026-12-23',
      overstay: true,
      visitorType: 'Walk-in',
      idType: 'National ID',
      idNumber: '71100001171',
      phone: '98761121',
    ),
  ];

  // Visitors List
  static List<Visitor> get visitors => VisitorData.visitors;
  static List<PreviousVisitor> get previousVisitors => VisitorData.previousVisitors;

  // Left Panel Texts
  static const String portalTitle = 'Visitor Portal';
  static const String buildingName = '[Building name]';
  static const String appTitle = 'Reception\nVisitor App';
  static const String appDescription =
      'Register visitors, issue access cards and record punch in and punch out for every visit.';
  static const String deviceInfo = 'This device: Main lobby · Desk 1';
  static const String versionInfo = 'Version 1.0 · Asia/Qatar time';

  // Sign In Form Texts
  static const String languageText = 'العربية';
  static const String signInTitle = 'Sign in';
  static const String signInSubtitle = 'Reception and security staff only';
  static const String usernameLabel = 'Staff ID or username';
  static const String usernameHint = 'e.g. maria.r';
  static const String passwordLabel = 'Password';
  static const String passwordHint = 'Enter password';
  static const String showPasswordText = 'Show';
  static const String hidePasswordText = 'Hide';
  static const String shiftLabel = 'Shift';
  static const String signInButtonText = 'Sign in';
  static const String dividerText = 'or';
  static const String cardReaderButtonText =
      'Tap your staff card on the reader';
  static const String forgotPasswordHelpText =
      'Forgot your password? Ask the security supervisor to reset it.';

  // Shift Options
  static const List<String> shifts = [
    'Morning · 06:00 – 14:00',
    'Evening · 14:00 – 22:00',
    'Night · 22:00 – 06:00',
  ];

  // Punch In / Scan ID Screen Texts
  static const List<String> idTypes = [
    'Qatar ID',
    'Passport',
    'GCC ID',
    'Driving licence',
  ];

  static const List<String> punchInSteps = [
    'Visit details',
    'Card & confirm',
  ];

  static const String placeIdTitle = 'Place the ID face down on the scanner';
  static const String placeIdSubtitle =
      'Both sides are read. For passport, open it at the photo page.';
  static const String scanNowButtonText = 'Scan now';
  static const String idRetentionNotice =
      'The ID image is kept for 90 days, then deleted.';
  static const String manualEntryLink =
      'Scanner not working? Type details by hand';

  // Automatic Checks
  static const String automaticChecksTitle = 'Automatic checks';
  static const List<AutomaticCheck> automaticChecks = [
    AutomaticCheck(
      title: 'ID readable',
      subtitle: 'Waiting for scan',
    ),
    AutomaticCheck(
      title: 'ID not expired',
    ),
    AutomaticCheck(
      title: 'Watchlist',
      subtitle: '—',
    ),
    AutomaticCheck(
      title: 'Invitation',
      subtitle: '—',
    ),
  ];

  // Visit Details Sample Data
  static const String sampleFullNameEn = 'Ahmed Khalid Al-Kuwari';
  static const String sampleFullNameAr = 'أحمد خالد الكواري';
  static const String sampleQid = '284 0123 4312';
  static const String sampleNationality = 'Qatar';
  static const String sampleDob = '14/06/1984';
  static const String sampleIdExpiry = '02/03/2028';
  static const String sampleMobile = '+974 5512 3344';
  static const String sampleCompany = 'Qatar Logistics';
  static const String sampleVisitorType = 'Business meeting';
  static const String sampleOffice = 'Gulf Tech Solutions · Fl 7';
  static const String sampleHost = 'Omar Farouk';
  static const String samplePurpose = 'Project meeting';
  static const String sampleBadgeNumber = 'V-0158';
  static const String sampleBadgeAccess = 'Floor 7 + lobby · valid to 18:00';
  static const List<String> visitDurationOptions = [
    '30 min',
    '1 hour',
    '2 hours',
    'Half day',
    'Full day',
    'Multi-day',
  ];

  // Watchlist Stop Screen Sample Data
  static const String watchlistHeaderTitle =
      'Security check · do not issue a card';
  static const String watchlistHeaderTime = '10:42';
  static const String watchlistMainTitle =
      'Waiting for supervisor decision';
  static const String watchlistAlertSubtitle =
      'Hamad Al-Naimi (security supervisor) was alerted at 10:42 · waiting 4 min';
  static const List<String> watchlistInstructions = [
    'Stay calm and polite. Ask the visitor to take a seat in the lobby.',
    'Do not tell the visitor about the watchlist or show them this screen.',
    'Keep their ID only if the supervisor asks you to.',
    'If the visitor becomes aggressive, call security straight away.',
  ];
  static const String supervisorExtButtonText =
      'Call supervisor · ext.\n1100';
  static const String securityExtButtonText =
      'Call security now · ext.\n1999';

  static const String personAtDeskTitle = 'Person at the desk';
  static const String personAtDeskName = 'Karim Nasser';
  static const String personAtDeskQid = 'QID 279••••630';
  static const String personAtDeskHost = 'Asked for Reem Al-Obaidli';

  static const String whyThisStoppedTitle = 'Why this stopped';
  static const String whyThisStoppedDesc =
      'The ID number matches an entry on the building watchlist. Details are visible to supervisors only.';
  static const String autoUpdateNotice =
      'This screen updates by itself when the supervisor decides.';

  // Host Approval Screen Sample Data
  static const String hostApprovalHeaderTitle = 'Punch In · host approval';
  static const String hostApprovalTime = '11:05';
  static const String walkInVisitorTag = 'Walk-in visitor';
  static const String waitingForHostTitle = 'Waiting for Omar Farouk';
  static const String waitingForHostSubtitle =
      'Asked 1 min 12 s ago · reception calls the office after 10 minutes';
  static const String pushNotificationStatus =
      'Push notification to the Host app · delivered 11:04';
  static const String smsNotificationStatus =
      'SMS to +974 •••• 4417 · delivered 11:04';
  static const String delegateNotificationStatus =
      'Delegate Aya Mostafa will be asked at 11:07 if no answer';
  static const String callOfficeHeader = 'No answer? Call the office';
  static const String callHostExtText = 'Call Omar · ext. 7214';
  static const String callReceptionExtText =
      'Call Gulf Tech reception · ext. 7000';
  static const String recordHostResponseInstruction =
      'After the call, record what the host said:';
  static const String hostSaidYesButtonText = 'Host said yes';
  static const String hostSaidNoButtonText = 'Host said no';
  static const String cancelVisitButtonText = 'Cancel visit';
  static const String seatNoticeText =
      'Ask the visitor to take a seat. No card is issued until the host says yes.';

  // Punch In Success / Card & Confirm Screen Sample Data
  static const String punchInSuccessTime = '11:06';
  static const String punchInSuccessTitle = 'Ahmed Al-Kuwari is punched in';
  static const String punchInSuccessSubtitle = '11:06 · expected out 12:06';
  static const String visitingTitle = 'Gulf Tech Solutions';
  static const String visitingSubtitle = 'Omar Farouk';
  static const String directionsTitle = 'Lift B · Floor 7';
  static const String directionsSubtitle = 'Turn right out of the lift';
  static const String cardAccessTitle = 'Lobby + Floor 7';
  static const String cardAccessSubtitle = 'Valid to 18:00 today';
  static const List<String> punchInLogs = [
    'Visit recorded with ID, photo and purpose',
    'Card V-0158 activated on the turnstiles',
    'Omar Farouk told by SMS and app: "Your visitor is on the way up"',
    'Visitor sent a text with the card number and expected time out',
  ];
  static const String cardIssuedTitle = 'Card issued';
  static const String cardIssuedNumber = 'V-0158';
  static const String cardIssuedInstructions =
      'Hand the card to the visitor and remind them to return it when they leave.';
  static const String visitorBadgeTitle = 'Visitor badge';
  static const String visitorBadgeSubtitle = 'Printed on Desk 1 printer';
  static const String printAgainButtonText = 'Print again';
  static const String backToHomeCountdownText = 'Back to home in 10 s';
  static const String punchInNextVisitorButtonText = 'Punch in next visitor';
  static const String doneButtonText = 'Done';

  // Scan Invite Screen Sample Data
  static const String scanInviteHeaderTitle = 'Scan invite QR';
  static const String scanInviteTime = '11:12';
  static const String holdQrInstructionsTitle =
      'Hold the invite QR up to the camera';
  static const String holdQrInstructionsSubtitle =
      'From the SMS, email or WhatsApp invitation';
  static const String noQrEnterCodeTitle = 'No QR? Enter the invite code';
  static const String sampleInviteCode = 'K7M-42Q';
  static const String invitationFoundBanner =
      'Invitation found · valid today 11:00 – 13:00';
  static const String inviteVisitorName = 'Sanjay Kumar';
  static const String inviteVisitorInitials = 'SK';
  static const String inviteVisitorSubtitle =
      '+974 3344 5566 · Invite code K7M-42Q';
  static const String invitedByHost = 'Omar Farouk';
  static const String invitedByCompany = 'Gulf Tech Solutions · Fl 7';
  static const String invitePurpose = 'Interview';
  static const String inviteDuration = 'Expected 1 hour';
  static const String inviteScheduledTime = '11:15';
  static const String inviteArrivalStatus = 'Arrived 3 min early';

  // Group Check-in Screen Sample Data
  static const String groupCheckinHeaderTitle = 'Group check-in';
  static const String groupCheckinTime = '12:56';
  static const String sampleGroupName = 'Tech training · cohort 3';
  static const String sampleGroupPurpose = 'Training';
  static const String sampleGroupLead = 'Layla Hassan';
  static const String bulkInviteNotice = '8 invited · 13:00 – 17:00 today';
  static const String membersSubtitle =
      'Every member scans their own ID and gets their own card';
  static const String membersProgressText = '5 of 8 ready';
  static const String addWalkInMemberButtonText = '+ Add walk-in member';
  static const String punchInMembersButtonText = 'Punch in 5 members';

  static const List<GroupMemberItem> groupMembers = [
    GroupMemberItem(
      name: 'Layla Hassan',
      initials: 'LH',
      subtitle: 'Group lead · QID',
      badgeNumber: 'V-0158',
      isGroupLead: true,
    ),
    GroupMemberItem(
      name: 'Ali Rahman',
      initials: 'AR',
      subtitle: 'QID',
      badgeNumber: 'V-0159',
    ),
    GroupMemberItem(
      name: 'Maya Joseph',
      initials: 'MJ',
      subtitle: 'QID',
      badgeNumber: 'V-0160',
    ),
    GroupMemberItem(
      name: 'Karim Aziz',
      initials: 'KA',
      subtitle: 'QID',
      badgeNumber: 'V-0161',
    ),
    GroupMemberItem(
      name: 'Sofia Nunez',
      initials: 'SN',
      subtitle: 'Passport',
      badgeNumber: 'V-0162',
    ),
    GroupMemberItem(
      name: 'Yasir Bakr',
      initials: 'YB',
      subtitle: 'Not scanned yet',
    ),
    GroupMemberItem(
      name: 'Hind Tamimi',
      initials: 'HT',
      subtitle: 'Not scanned yet',
    ),
    GroupMemberItem(
      name: 'David Park',
      initials: 'DP',
      subtitle: 'Not scanned yet',
    ),
  ];

  // Visitor Details Screen Sample Data
  static const String visitorDetailsHeaderTitle = 'Visitor details';
  static const String visitorDetailsTime = '11:02';
  static const String sampleOverstayTime = 'Overstaying 1 h 21 min';
  static const String samplePunchedInTime = '08:41';
  static const String sampleExpectedOutTime = '10:00';
  static const String sampleTimeInside = '2 h 21 min';
  static const String sampleVisitorCardNumber = 'V-0147';
  static const String samplePastVisitsCount = '22';
  static const String sampleHostInitials = 'SH';
  static const String sampleHostName = 'Sara Haddad';
  static const String sampleHostSub = 'Al Noor Legal · Floor 12 · ext. 1240';
  static const String extendNoticeText = 'The host gets a text when you extend.';
  static const String reportCardLostButtonText = 'Report card lost';
  static const String reprintBadgeButtonText = 'Reprint badge';
  static const String punchOutButtonText = 'Punch out';

  static const List<TimelineEventItem> todayTimelineEvents = [
    TimelineEventItem(
      time: '08:41',
      text: 'Punched in at Main lobby · Desk 1 by Maria R.',
      type: TimelineEventType.primary,
    ),
    TimelineEventItem(
      time: '08:41',
      text: 'Card V-0147 issued · Floor 12 + lobby',
      type: TimelineEventType.primary,
    ),
    TimelineEventItem(
      time: '08:43',
      text: 'Turnstile · Lift B to Floor 12',
      type: TimelineEventType.neutral,
    ),
    TimelineEventItem(
      time: '10:00',
      text: 'Expected out time passed',
      type: TimelineEventType.warning,
    ),
    TimelineEventItem(
      time: '10:30',
      text: 'Sara Haddad reminded by SMS',
      type: TimelineEventType.warning,
    ),
  ];

  // Punch Out Screen Sample Data
  static const String punchOutHeaderTitle = 'Punch Out';
  static const String punchOutHeaderTime = '11:06';
  static const String tapAccessCardTitle = 'Tap the access card';
  static const String tapAccessCardSubtitle =
      'Hold the visitor\'s card on the reader.\nThe visit closes and the card goes back to stock.';
  static const String detectedCardPillText = 'Card V-0147 detected';
  static const String totalTimeOnPremisesLabel = 'Total time on premises';
  static const String sampleTotalTimeOnPremises = '2 h 25 min';
  static const String overstayNoticeText = '25 min over expected 2 h';
  static const String accessCardSectionTitle = 'Access card V-0147';
  static const String cardReturnedButtonText = 'Card returned';
  static const String cardNotReturnedButtonText = 'Not returned / lost';
  static const String visitorRatingLabel = 'Visitor rating (optional)';
  static const String confirmPunchOutButtonText = 'Confirm Punch Out';

  // Card Stock Screen Sample Data
  static const String cardStockHeaderTitle = 'Card stock';
  static const String cardStockHeaderTime = '11:20';
  static const String availableCardsCount = '31';
  static const String issuedCardsCount = '22';
  static const String notReturnedCardsCount = '2';
  static const String lostCardsCount = '1';

  static const List<CardStockItem> cardStockItems = [
    CardStockItem(
      cardNo: 'V-0147',
      type: 'Visitor',
      access: 'Fl 12 + lobby',
      status: CardStockStatus.issued,
      holderOrLastUse: 'Ahmed Al-Kuwari · since 08:41',
    ),
    CardStockItem(
      cardNo: 'V-0088',
      type: 'Visitor',
      access: 'Fl 15 + lobby',
      status: CardStockStatus.issued,
      holderOrLastUse: 'Elena Petrova · since 07:58',
    ),
    CardStockItem(
      cardNo: 'C-0021',
      type: 'Contractor',
      access: 'Fl 3, plant room',
      status: CardStockStatus.issued,
      holderOrLastUse: 'Mohammed Saleh · since 09:30',
    ),
    CardStockItem(
      cardNo: 'C-0014',
      type: 'Contractor',
      access: 'Fl 3, plant room',
      status: CardStockStatus.notReturned,
      holderOrLastUse: 'Joseph Mathew · 21 Nov, 13:10',
    ),
    CardStockItem(
      cardNo: 'V-0119',
      type: 'Visitor',
      access: 'Fl 4 + lobby',
      status: CardStockStatus.notReturned,
      holderOrLastUse: 'Walk-in · 21 Nov, 16:22',
    ),
    CardStockItem(
      cardNo: 'V-0158',
      type: 'Visitor',
      access: 'Any floor (set at issue)',
      status: CardStockStatus.available,
      holderOrLastUse: 'Returned today 10:12',
    ),
    CardStockItem(
      cardNo: 'V-0159',
      type: 'Visitor',
      access: 'Any floor (set at issue)',
      status: CardStockStatus.available,
      holderOrLastUse: 'Returned today 09:47',
    ),
    CardStockItem(
      cardNo: 'D-0010',
      type: 'Delivery',
      access: 'Lobby + loading bay',
      status: CardStockStatus.available,
      holderOrLastUse: 'Returned today 10:59',
    ),
    CardStockItem(
      cardNo: 'P-0003',
      type: 'VIP',
      access: 'All floors',
      status: CardStockStatus.available,
      holderOrLastUse: 'Last used 18 Nov',
    ),
    CardStockItem(
      cardNo: 'V-0072',
      type: 'Visitor',
      access: '—',
      status: CardStockStatus.lost,
      holderOrLastUse: 'Reported 9 Nov · replacement charged',
    ),
  ];
}

class GroupMemberItem {
  final String name;
  final String initials;
  final String subtitle;
  final String? badgeNumber;
  final bool isGroupLead;

  const GroupMemberItem({
    required this.name,
    required this.initials,
    required this.subtitle,
    this.badgeNumber,
    this.isGroupLead = false,
  });
}

enum TimelineEventType { primary, neutral, warning }

class TimelineEventItem {
  final String time;
  final String text;
  final TimelineEventType type;

  const TimelineEventItem({
    required this.time,
    required this.text,
    required this.type,
  });
}

enum CardStockStatus { available, issued, notReturned, lost }

class CardStockItem {
  final String cardNo;
  final String type;
  final String access;
  final CardStockStatus status;
  final String holderOrLastUse;

  const CardStockItem({
    required this.cardNo,
    required this.type,
    required this.access,
    required this.status,
    required this.holderOrLastUse,
  });
}
