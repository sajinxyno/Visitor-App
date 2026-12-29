import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/visitor_visit.dart';
import 'punch_out_screen.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../widgets/screen_header.dart';

class VisitorDetailsScreen extends StatefulWidget {
  final VisitorVisit? visitor;

  const VisitorDetailsScreen({
    super.key,
    this.visitor,
  });

  @override
  State<VisitorDetailsScreen> createState() => _VisitorDetailsScreenState();
}

class _VisitorDetailsScreenState extends State<VisitorDetailsScreen> {
  int? _selectedExtendOptionIndex;

  final List<String> _extendOptions = [
    '+30 min from now',
    '+1 hour',
    '+2 hours',
    'Until 18:00',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header Bar
          ScreenHeader(
            title: DummyData.visitorDetailsHeaderTitle,
            subtitle: DummyData.deskLocation,
            time: DummyData.visitorDetailsTime,
            onBackPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
          ),

          // Main Layout Area
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isSmall = constraints.maxWidth < 950;
                final leftWidth = isSmall ? 280.0 : 340.0;
                final spacing = isSmall ? AppSpacing.medium : AppSpacing.large;

                return Padding(
                  padding: EdgeInsets.all(spacing),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Column: Visitor Profile & Host Info
                      SizedBox(
                        width: leftWidth,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: AppRadius.largeRadius,
                            border: Border.all(color: AppColors.border),
                          ),
                          padding: EdgeInsets.all(isSmall ? AppSpacing.medium : AppSpacing.large),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Profile Header (Photo, Name, Company, Overstay Tag)
                                _buildVisitorProfileHeader(),

                                const SizedBox(height: AppSpacing.large),

                                // 2x2 Info Grid (QID, Mobile, Visitor type, Past visits)
                                _buildVisitorInfoGrid(),

                                const SizedBox(height: AppSpacing.large),
                                const Divider(
                                  color: AppColors.border,
                                  height: 1,
                                ),
                                const SizedBox(height: AppSpacing.large),

                                // Host Info & Call Host Action
                                _buildHostSection(),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: spacing),

                      // Right Column: Stats, Extend Visit, Timeline & Action Buttons
                      Expanded(
                        child: Column(
                          children: [
                            // Top Card: Stats & Extend Visit Options
                            _buildStatsAndExtendCard(),

                            const SizedBox(height: AppSpacing.large),

                            // Timeline Log Card
                            Expanded(
                              child: _buildTimelineCard(),
                            ),

                            const SizedBox(height: AppSpacing.regular),

                            // Bottom Action Buttons (Report card lost, Reprint badge, Punch out)
                            _buildBottomActionBar(context),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // LEFT COLUMN WIDGETS
  // ---------------------------------------------------------------------------

  /// Visitor Photo, Name, Company & Overstay Tag (Laid out neatly without overlap)
  Widget _buildVisitorProfileHeader() {
    final v = widget.visitor;
    final name = v?.visitorName.isNotEmpty == true ? v!.visitorName : DummyData.sampleFullNameEn;
    final company = v?.visitorCompany.isNotEmpty == true ? v!.visitorCompany : DummyData.sampleCompany;
    final overstay = v?.overstay == true;
    final expectedOut = v?.expectedOutTime;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 85,
          height: 95,
          decoration: BoxDecoration(
            color: AppColors.neutralLight,
            borderRadius: AppRadius.regularRadius,
          ),
          alignment: Alignment.center,
          child: const Text(
            'Photo at punch\nin',
            textAlign: TextAlign.center,
            style: AppTextStyles.smallCaption,
          ),
        ),
        const SizedBox(width: AppSpacing.mediumLarge),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: AppTextStyles.headerTitle,
              ),
              const SizedBox(height: 3),
              Text(
                company,
                style: AppTextStyles.subtitle,
              ),
              const SizedBox(height: AppSpacing.small),

              // Overstaying Tag Pill (Neat 1-line format)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.semiMedium,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: overstay ? AppColors.warningLight : AppColors.primaryLight,
                  borderRadius: AppRadius.regularRadius,
                ),
                child: Text(
                  overstay
                      ? (expectedOut != null ? 'Overstaying · Exp: $expectedOut' : DummyData.sampleOverstayTime)
                      : (expectedOut != null ? 'Expected out: $expectedOut' : 'Inside'),
                  style: TextStyle(
                    color: overstay ? AppColors.warning : AppColors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 2x2 Grid of QID, Mobile, Visitor type, Past visits
  Widget _buildVisitorInfoGrid() {
    final v = widget.visitor;
    final cardNumber = v?.cardNumber.isNotEmpty == true ? v!.cardNumber : '—';
    final visitorType = v?.visitorType.isNotEmpty == true ? v!.visitorType : DummyData.sampleVisitorType;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildGridItem(
                label: 'Card / Badge',
                value: cardNumber,
              ),
            ),
            Expanded(
              child: _buildGridItem(
                label: 'Mobile',
                value: DummyData.sampleMobile,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.mediumLarge),
        Row(
          children: [
            Expanded(
              child: _buildGridItem(
                label: 'Visitor type',
                value: visitorType,
              ),
            ),
            Expanded(
              child: _buildGridItem(
                label: 'Past visits',
                value: DummyData.samplePastVisitsCount,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGridItem({required String label, required String value}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.smallCaption,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: AppTextStyles.cardTitle,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  /// Host Info & Call Host Button
  Widget _buildHostSection() {
    final v = widget.visitor;
    final hostName = v?.hostName.isNotEmpty == true ? v!.hostName : DummyData.sampleHostName;
    final hostSub = v != null && v.tenantName.isNotEmpty
        ? '${v.tenantName} · Floor ${v.floor}'
        : DummyData.sampleHostSub;
    final initials = hostName.isNotEmpty
        ? hostName.split(' ').map((s) => s.isNotEmpty ? s[0] : '').take(2).join().toUpperCase()
        : DummyData.sampleHostInitials;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Host',
          style: TextStyle(
            color: AppColors.textGrey,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.primaryLight,
              child: Text(
                initials,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hostName,
                    style: AppTextStyles.cardTitle,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    hostSub,
                    style: AppTextStyles.caption,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.regular),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              side: const BorderSide(color: AppColors.border, width: 1.5),
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadius.mediumRadius,
              ),
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.medium),
            ),
            child: const Text(
              'Call host',
              style: AppTextStyles.secondaryButton,
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // RIGHT COLUMN WIDGETS
  // ---------------------------------------------------------------------------

  /// Top Card: Punched in, Expected out, Time inside, Card + Extend Visit options
  Widget _buildStatsAndExtendCard() {
    final v = widget.visitor;
    final punchIn = v?.punchInTime.isNotEmpty == true ? v!.punchInTime : DummyData.samplePunchedInTime;
    final expectedOut = v?.expectedOutTime ?? DummyData.sampleExpectedOutTime;
    final timeInside = v != null ? v.timeInside : DummyData.sampleTimeInside;
    final cardNum = v?.cardNumber.isNotEmpty == true ? v!.cardNumber : DummyData.sampleVisitorCardNumber;
    final expectedOutColor = v?.overstay == true ? AppColors.warning : AppColors.textDark;

    return Container(
      padding: AppSpacing.paddingCard,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.largeRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 4 Stats Items Row
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  label: 'Punched in',
                  value: punchIn,
                  valueColor: AppColors.textDark,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  label: 'Expected out',
                  value: expectedOut,
                  valueColor: expectedOutColor,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  label: 'Time inside',
                  value: timeInside,
                  valueColor: AppColors.textDark,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  label: 'Card',
                  value: cardNum,
                  valueColor: AppColors.textDark,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.regular),
          const Divider(
            color: AppColors.border,
            height: 1,
          ),
          const SizedBox(height: AppSpacing.regular),

          // Extend the visit section
          const Text(
            'Extend the visit',
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.semiMedium),

          // Extend Chips Row
          Wrap(
            spacing: AppSpacing.semiMedium,
            runSpacing: AppSpacing.semiMedium,
            children: List.generate(_extendOptions.length, (index) {
              final isSelected = _selectedExtendOptionIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedExtendOptionIndex =
                        isSelected ? null : index;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.regular,
                    vertical: AppSpacing.semiMedium,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Colors.white,
                    borderRadius: AppRadius.extraLargeRadius,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.border,
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    _extendOptions[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textDark,
                      fontSize: 13,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w600,
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: AppSpacing.semiMedium),

          const Text(
            DummyData.extendNoticeText,
            style: AppTextStyles.caption,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String label,
    required String value,
    required Color valueColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.smallCaption,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  /// Today's Timeline Card
  Widget _buildTimelineCard() {
    return Container(
      padding: AppSpacing.paddingCard,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.largeRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Today',
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.regular),
          Expanded(
            child: SingleChildScrollView(
              child: _buildTimelineEventsList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineEventsList() {
    final v = widget.visitor;
    final events = v != null
        ? [
            TimelineEventItem(
              time: v.punchInTime,
              text: 'Punched in on ${v.formattedPunchInDate} · Floor ${v.floor}',
              type: TimelineEventType.primary,
            ),
            if (v.cardNumber.isNotEmpty)
              TimelineEventItem(
                time: v.punchInTime,
                text: 'Card ${v.cardNumber} issued · Floor ${v.floor}',
                type: TimelineEventType.primary,
              ),
            if (v.overstay)
              const TimelineEventItem(
                time: '—',
                text: 'Expected out time passed',
                type: TimelineEventType.warning,
              ),
          ]
        : DummyData.todayTimelineEvents;

    return Column(
      children: List.generate(events.length, (index) {
        final event = events[index];
        final dotColor = event.type == TimelineEventType.primary
            ? AppColors.primary
            : event.type == TimelineEventType.warning
                ? AppColors.warning
                : AppColors.textGrey;

        return Padding(
          padding: EdgeInsets.only(
            bottom: index < events.length - 1 ? AppSpacing.regular : 0,
          ),
          child: Row(
            children: [
              SizedBox(
                width: 50,
                child: Text(
                  event.time,
                  style: AppTextStyles.caption,
                ),
              ),
              Container(
                width: AppSpacing.small,
                height: AppSpacing.small,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: AppSpacing.mediumLarge),
              Expanded(
                child: Text(
                  event.text,
                  style: AppTextStyles.body,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  /// Bottom Action Buttons Row
  Widget _buildBottomActionBar(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Report card lost
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              side: const BorderSide(color: AppColors.dangerBorder, width: 1.5),
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadius.mediumRadius,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.mediumLarge,
                vertical: AppSpacing.medium,
              ),
            ),
            child: const Text(
              DummyData.reportCardLostButtonText,
              style: TextStyle(
                color: AppColors.danger,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: AppSpacing.medium),

          // Reprint badge
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              side: const BorderSide(color: AppColors.border, width: 1.5),
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadius.mediumRadius,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.mediumLarge,
                vertical: AppSpacing.medium,
              ),
            ),
            child: const Text(
              DummyData.reprintBadgeButtonText,
              style: AppTextStyles.secondaryButton,
            ),
          ),

          const SizedBox(width: AppSpacing.medium),

          // Punch out
          ElevatedButton(
            onPressed: () async {
              final nav = Navigator.of(context);
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PunchOutScreen(visitor: widget.visitor),
                ),
              );

              if (!mounted) return;

              if (result == true) {
                nav.pop(true);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.navy,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.mediumLarge,
                vertical: AppSpacing.medium,
              ),
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadius.circularRadius,
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.logout,
                  color: Colors.white,
                  size: 18,
                ),
                SizedBox(width: AppSpacing.small),
                Text(
                  DummyData.punchOutButtonText,
                  style: AppTextStyles.primaryButton,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
