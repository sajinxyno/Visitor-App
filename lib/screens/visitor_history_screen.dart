import 'package:flutter/material.dart';
import '../models/previous_visitor.dart';
import '../models/visitor_visit.dart';
import '../services/home_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../widgets/screen_header.dart';

/// Visitor History Screen displaying detailed profile information and past visit history
/// for a selected visitor. Designed to match the mentor's reference UI layout.
class VisitorHistoryScreen extends StatefulWidget {
  final PreviousVisitor? visitor;
  final int? visitorId;
  final String? visitorName;

  const VisitorHistoryScreen({
    super.key,
    this.visitor,
    this.visitorId,
    this.visitorName,
  });

  int get effectiveVisitorId => visitor?.id ?? visitorId ?? 0;
  String get effectiveVisitorName => visitor?.fullName ?? visitorName ?? 'Visitor';

  @override
  State<VisitorHistoryScreen> createState() => _VisitorHistoryScreenState();
}

class _VisitorHistoryScreenState extends State<VisitorHistoryScreen> {
  final HomeService _homeService = HomeService();

  bool _isLoading = true;
  String? _errorMessage;
  VisitorDetails? _visitorDetails;
  List<VisitorVisit> _visits = [];

  @override
  void initState() {
    super.initState();
    _fetchVisitHistory();
  }

  Future<void> _fetchVisitHistory() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await _homeService.getVisitorVisits(widget.effectiveVisitorId);
      if (!mounted) return;

      setState(() {
        _visitorDetails = result['visitor'] as VisitorDetails?;
        _visits = (result['visits'] as List<VisitorVisit>?) ?? [];
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Error fetching visitor history: $e');
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Failed to load visit history. Please try again.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Screen Header
          ScreenHeader(
            title: 'Visit history',
            subtitle: 'Test Building',
            time: '15:24',
            onBackPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
          ),

          // Main Layout Content
          Expanded(
            child: Padding(
              padding: AppSpacing.paddingScreen,
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    )
                  : _errorMessage != null
                      ? _buildErrorState()
                      : LayoutBuilder(
                          builder: (context, constraints) {
                            final isSmall = constraints.maxWidth < 900;
                            final leftWidth = isSmall ? 270.0 : 320.0;
                            final gap = isSmall ? AppSpacing.medium : AppSpacing.extraLarge;

                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Left Column: Visitor Profile & ID Details Card
                                SizedBox(
                                  width: leftWidth,
                                  child: SingleChildScrollView(
                                    child: _buildVisitorDetailsCard(),
                                  ),
                                ),

                                SizedBox(width: gap),

                                // Right Column: Visits History List Card
                                Expanded(
                                  child: _buildVisitsListCard(),
                                ),
                              ],
                            );
                          },
                        ),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the left panel card containing visitor initials, name, saved ID details, and last completed visit
  Widget _buildVisitorDetailsCard() {
    final name = _visitorDetails?.fullName.isNotEmpty == true
        ? _visitorDetails!.fullName
        : widget.effectiveVisitorName;

    final initials = _visitorDetails != null
        ? _visitorDetails!.initials
        : (widget.visitor?.initials ?? 'V');

    // Get date of last completed visit
    final lastVisitDate = _visits.isNotEmpty
        ? _visits.first.formattedPunchInDate
        : (widget.visitor?.formattedLastVisitDate ?? '—');

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.largeRadius,
        border: Border.all(color: AppColors.border),
      ),
      padding: AppSpacing.paddingCard,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Section Title
          const Text(
            'Visitor details',
            style: AppTextStyles.sectionTitle,
          ),
          const SizedBox(height: AppSpacing.regular),

          // Visitor Avatar & Name Row
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primaryLight,
                child: Text(
                  initials,
                  style: AppTextStyles.link.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.medium),
              Expanded(
                child: Text(
                  name,
                  style: AppTextStyles.cardHeading.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.regular),

          const Divider(color: AppColors.border, height: 1),
          const SizedBox(height: AppSpacing.regular),

          // Saved ID Details Subheading
          const Text(
            'Saved ID details',
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(height: AppSpacing.mediumLarge),

          // ID Details Key-Value Table
          _buildIdDetailRow('ID type', _visitorDetails?.idType ?? 'Qatar ID'),
          const SizedBox(height: AppSpacing.medium),
          _buildIdDetailRow('ID number', _visitorDetails?.maskedId ?? '*****055'),
          const SizedBox(height: AppSpacing.medium),
          _buildIdDetailRow('Nationality', _visitorDetails?.nationality ?? 'INDIA'),
          const SizedBox(height: AppSpacing.medium),
          _buildIdDetailRow('Date of birth', _visitorDetails?.formattedDob ?? 'Jun 16, 1990'),
          const SizedBox(height: AppSpacing.medium),
          _buildIdDetailRow('ID expiry', _visitorDetails?.formattedExpiry ?? 'Jan 30, 2027'),

          const SizedBox(height: AppSpacing.extraLarge),

          // Last Completed Visit Card Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.regular),
            decoration: BoxDecoration(
              color: AppColors.surfaceSubtle,
              borderRadius: AppRadius.regularRadius,
              border: Border.all(color: AppColors.border.withValues(alpha: 0.6)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Last completed visit',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 4),
                Text(
                  lastVisitDate,
                  style: AppTextStyles.cardHeading.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Builds a single key-value row for the Saved ID Details section
  Widget _buildIdDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: AppTextStyles.caption,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.body.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
            textAlign: TextAlign.left,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  /// Builds the right panel containing the list of visits
  Widget _buildVisitsListCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.largeRadius,
        border: Border.all(color: AppColors.border),
      ),
      padding: AppSpacing.paddingCard,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          const Text(
            'Visits',
            style: AppTextStyles.sectionTitle,
          ),
          const SizedBox(height: AppSpacing.regular),

          // Visit Cards List
          Expanded(
            child: _visits.isEmpty
                ? _buildEmptyVisitsState()
                : ListView.builder(
                    itemCount: _visits.length,
                    itemBuilder: (context, index) {
                      return _buildVisitCard(_visits[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  /// Builds an individual visit card matching the mentor's layout reference
  Widget _buildVisitCard(VisitorVisit visit) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.regular),
      padding: const EdgeInsets.all(AppSpacing.regular),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.regularRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Purpose & Status Badge
          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                color: AppColors.primary,
                size: 20,
              ),
              const SizedBox(width: AppSpacing.medium),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Purpose',
                    style: AppTextStyles.caption,
                  ),
                  Text(
                    visit.purpose.isNotEmpty ? visit.purpose : 'Meeting',
                    style: AppTextStyles.cardHeading.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const Spacer(),

              // Status Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.mediumLarge,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: AppRadius.circularRadius,
                ),
                child: Text(
                  visit.status.isNotEmpty ? visit.status : 'Completed',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.medium),

          const Divider(color: AppColors.border, height: 1),
          const SizedBox(height: AppSpacing.medium),

          // Key-Value Grid Details (Office, Host, Floor, Access Card, Visitor Type)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    _buildVisitDetailRow('Office', visit.tenantName.isNotEmpty ? visit.tenantName : 'Test Office'),
                    const SizedBox(height: AppSpacing.small),
                    _buildVisitDetailRow('Host', visit.hostName.isNotEmpty ? visit.hostName : 'Test Host'),
                    const SizedBox(height: AppSpacing.small),
                    _buildVisitDetailRow('Floor', visit.floor.isNotEmpty ? visit.floor : '1'),
                    const SizedBox(height: AppSpacing.small),
                    _buildVisitDetailRow('Access card', visit.cardNumber.isNotEmpty ? visit.cardNumber : 'V1'),
                    const SizedBox(height: AppSpacing.small),
                    _buildVisitDetailRow('Visitor type', visit.visitorType.isNotEmpty ? visit.visitorType : 'Business meeting'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.regular),

          // Bottom Metrics Boxes (Responsive Grid / Wrap)
          LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 650;
              if (isNarrow) {
                return Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: _buildMetricBox('Visit date', visit.formattedPunchInDate)),
                        const SizedBox(width: AppSpacing.small),
                        Expanded(child: _buildMetricBox('Check-in', visit.punchInTime.isNotEmpty ? visit.punchInTime : '15:45')),
                        const SizedBox(width: AppSpacing.small),
                        Expanded(child: _buildMetricBox('Check-out', visit.punchOutTime ?? '—')),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.small),
                    Row(
                      children: [
                        Expanded(child: _buildMetricBox('Expected check-out', visit.expectedOutTime ?? '—')),
                        const SizedBox(width: AppSpacing.small),
                        Expanded(child: _buildMetricBox('Planned duration', visit.plannedDuration)),
                        const SizedBox(width: AppSpacing.small),
                        Expanded(child: _buildMetricBox('Time inside', visit.timeInside)),
                      ],
                    ),
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(child: _buildMetricBox('Visit date', visit.formattedPunchInDate)),
                  const SizedBox(width: AppSpacing.small),
                  Expanded(child: _buildMetricBox('Check-in', visit.punchInTime.isNotEmpty ? visit.punchInTime : '15:45')),
                  const SizedBox(width: AppSpacing.small),
                  Expanded(child: _buildMetricBox('Check-out', visit.punchOutTime ?? '—')),
                  const SizedBox(width: AppSpacing.small),
                  Expanded(child: _buildMetricBox('Expected check-out', visit.expectedOutTime ?? '—')),
                  const SizedBox(width: AppSpacing.small),
                  Expanded(child: _buildMetricBox('Planned duration', visit.plannedDuration)),
                  const SizedBox(width: AppSpacing.small),
                  Expanded(child: _buildMetricBox('Time inside', visit.timeInside)),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  /// Builds a key-value detail row inside a visit card
  Widget _buildVisitDetailRow(String label, String value) {
    return Row(
      children: [
        SizedBox(
          width: 110,
          child: Text(
            label,
            style: AppTextStyles.caption,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.body.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ),
      ],
    );
  }

  /// Builds a single metric box in the 6-box bottom metrics row
  Widget _buildMetricBox(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: AppRadius.smallRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.smallCaption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTextStyles.body.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  /// Builds empty state when no visits exist
  Widget _buildEmptyVisitsState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.history_toggle_off,
            size: 48,
            color: AppColors.textGrey,
          ),
          const SizedBox(height: AppSpacing.medium),
          const Text(
            'No visit history found',
            style: AppTextStyles.cardHeading,
          ),
          const SizedBox(height: AppSpacing.xs),
          const Text(
            'This visitor has no recorded visit history',
            style: AppTextStyles.caption,
          ),
        ],
      ),
    );
  }

  /// Builds error state with retry button
  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 48,
            color: AppColors.danger,
          ),
          const SizedBox(height: AppSpacing.medium),
          Text(
            _errorMessage ?? 'An error occurred',
            style: AppTextStyles.cardHeading,
          ),
          const SizedBox(height: AppSpacing.regular),
          ElevatedButton(
            onPressed: _fetchVisitHistory,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.smallRadius,
              ),
            ),
            child: const Text('Retry', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
