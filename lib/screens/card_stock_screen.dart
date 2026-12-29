import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../widgets/screen_header.dart';

class CardStockScreen extends StatefulWidget {
  const CardStockScreen({super.key});

  @override
  State<CardStockScreen> createState() => _CardStockScreenState();
}

class _CardStockScreenState extends State<CardStockScreen> {
  int _selectedFilterIndex = 0;
  late final ScrollController _tableScrollController;

  final List<String> _filters = [
    'All (56)',
    'Available (31)',
    'Issued (22)',
    'Not returned (2)',
    'Lost / damaged (1)',
  ];

  @override
  void initState() {
    super.initState();
    _tableScrollController = ScrollController();
  }

  @override
  void dispose() {
    _tableScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header Bar
          ScreenHeader(
            title: DummyData.cardStockHeaderTitle,
            subtitle: DummyData.deskLocation,
            time: DummyData.cardStockHeaderTime,
            onBackPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
          ),

          // Main Body Layout
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isSmall = constraints.maxWidth < 950;
                final rightWidth = isSmall ? 280.0 : 340.0;
                final gap = isSmall ? AppSpacing.medium : AppSpacing.large;

                return Padding(
                  padding: EdgeInsets.all(isSmall ? AppSpacing.medium : AppSpacing.large),
                  child: Column(
                    children: [
                      // Top Row: 4 Metric Cards
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _buildMetricCardsRow(),
                          ],
                        ),
                      ),

                      SizedBox(height: gap),

                      // Lower Section: Table Card (Left) & Quick Actions (Right)
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Column Card: Table & Filter Pills
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: AppRadius.largeRadius,
                                  border: Border.all(color: AppColors.border),
                                ),
                                padding: EdgeInsets.all(isSmall ? AppSpacing.medium : AppSpacing.large),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Filter Pills Row
                                    _buildFilterPillsRow(),

                                    const SizedBox(height: AppSpacing.regular),

                                    // Horizontally Scrollable Table Header & List
                                    Expanded(
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: SizedBox(
                                          width: 580,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              // Table Header Row
                                              _buildTableHeaderRow(),

                                              const SizedBox(height: AppSpacing.semiMedium),
                                              const Divider(
                                                color: AppColors.border,
                                                height: 1,
                                              ),
                                              const SizedBox(height: AppSpacing.semiMedium),

                                              // Scrollable Table List
                                              Expanded(
                                                child: Scrollbar(
                                                  controller: _tableScrollController,
                                                  thumbVisibility: true,
                                                  thickness: 4,
                                                  radius: const Radius.circular(2),
                                                  child: ListView.separated(
                                                    controller: _tableScrollController,
                                                    physics: const AlwaysScrollableScrollPhysics(),
                                                    padding: const EdgeInsets.only(right: AppSpacing.medium),
                                                    itemCount: DummyData.cardStockItems.length,
                                                    separatorBuilder: (context, index) => const Divider(
                                                      color: AppColors.neutralLight,
                                                      height: 1,
                                                    ),
                                                    itemBuilder: (context, index) {
                                                      return _buildTableRow(
                                                        DummyData.cardStockItems[index],
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(width: gap),

                            // Right Column: Card Look Up Reader & Action Buttons
                            SizedBox(
                              width: rightWidth,
                              child: Column(
                                children: [
                                  // Dark Navy Card Reader Card
                                  _buildCardReaderCard(),

                                  const SizedBox(height: AppSpacing.mediumLarge),

                                  // 4 Quick Action Buttons
                                  _buildActionButton(
                                    icon: Icons.add,
                                    iconColor: AppColors.primary,
                                    label: 'Add card to stock',
                                  ),
                                  const SizedBox(height: AppSpacing.semiMedium),
                                  _buildActionButton(
                                    icon: Icons.error_outline,
                                    iconColor: AppColors.warning,
                                    label: 'Mark lost or damaged',
                                  ),
                                  const SizedBox(height: AppSpacing.semiMedium),
                                  _buildActionButton(
                                    icon: Icons.sync,
                                    iconColor: AppColors.primary,
                                    label: 'Move cards to another desk',
                                  ),
                                  const SizedBox(height: AppSpacing.semiMedium),
                                  _buildActionButton(
                                    icon: Icons.credit_card_outlined,
                                    iconColor: AppColors.primary,
                                    label: 'Request more cards',
                                  ),
                                ],
                              ),
                            ),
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
  // TOP ROW METRIC CARDS
  // ---------------------------------------------------------------------------

  Widget _buildMetricCardsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildMetricCard(
            label: 'Available',
            value: DummyData.availableCardsCount,
            valueColor: AppColors.primary,
            subtitle: 'Low-stock alert below 10',
          ),
        ),
        const SizedBox(width: AppSpacing.regular),
        Expanded(
          child: _buildMetricCard(
            label: 'Issued now',
            value: DummyData.issuedCardsCount,
            valueColor: AppColors.textDark,
            subtitle: 'With visitors inside',
          ),
        ),
        const SizedBox(width: AppSpacing.regular),
        Expanded(
          child: _buildMetricCard(
            label: 'Not returned',
            value: DummyData.notReturnedCardsCount,
            valueColor: AppColors.warning,
            subtitle: 'Auto-disabled',
          ),
        ),
        const SizedBox(width: AppSpacing.regular),
        Expanded(
          child: _buildMetricCard(
            label: 'Lost or damaged',
            value: DummyData.lostCardsCount,
            valueColor: AppColors.danger,
            subtitle: 'This month',
          ),
        ),
      ],
    );
  }

  Widget _buildMetricCard({
    required String label,
    required String value,
    required Color valueColor,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.large,
        vertical: AppSpacing.regular,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.largeRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: AppTextStyles.smallCaption,
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // LEFT COLUMN TABLE WIDGETS
  // ---------------------------------------------------------------------------

  /// Filter Pills Bar
  Widget _buildFilterPillsRow() {
    return Wrap(
      spacing: AppSpacing.semiMedium,
      runSpacing: AppSpacing.semiMedium,
      children: List.generate(_filters.length, (index) {
        final isSelected = _selectedFilterIndex == index;
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedFilterIndex = index;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.regular,
              vertical: AppSpacing.small,
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : Colors.white,
              borderRadius: AppRadius.extraLargeRadius,
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border,
                width: 1,
              ),
            ),
            child: Text(
              _filters[index],
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.textDark,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
              ),
            ),
          ),
        );
      }),
    );
  }

  /// Header labels for table columns
  Widget _buildTableHeaderRow() {
    return const Row(
      children: [
        SizedBox(
          width: 90,
          child: Text(
            'Card no.',
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          width: 100,
          child: Text(
            'Type',
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          width: 180,
          child: Text(
            'Access',
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          width: 120,
          child: Text(
            'Status',
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: Text(
            'Holder / last use',
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  /// Individual table row item
  Widget _buildTableRow(CardStockItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.medium),
      child: Row(
        children: [
          // Card no.
          SizedBox(
            width: 90,
            child: Text(
              item.cardNo,
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // Type
          SizedBox(
            width: 100,
            child: Text(
              item.type,
              style: AppTextStyles.body,
            ),
          ),

          // Access
          SizedBox(
            width: 180,
            child: Text(
              item.access,
              style: AppTextStyles.body,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // Status Badge Tag Pill
          SizedBox(
            width: 120,
            child: Align(
              alignment: Alignment.centerLeft,
              child: _buildStatusBadge(item.status),
            ),
          ),

          // Holder / last use
          Expanded(
            child: Text(
              item.holderOrLastUse,
              style: AppTextStyles.body,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  /// Badge Pill Widget for status
  Widget _buildStatusBadge(CardStockStatus status) {
    Color bg;
    Color fg;
    String label;

    switch (status) {
      case CardStockStatus.issued:
        bg = const Color(0xFFEEF2FF);
        fg = const Color(0xFF4F46E5);
        label = 'Issued';
        break;
      case CardStockStatus.notReturned:
        bg = AppColors.warningLight;
        fg = AppColors.warning;
        label = 'Not returned';
        break;
      case CardStockStatus.available:
        bg = AppColors.primaryLight;
        fg = AppColors.primary;
        label = 'Available';
        break;
      case CardStockStatus.lost:
        bg = AppColors.dangerLight;
        fg = AppColors.danger;
        label = 'Lost';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.semiMedium,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.regularRadius,
      ),
      child: Text(
        label,
        style: TextStyle(
          color: fg,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // RIGHT COLUMN QUICK ACTIONS
  // ---------------------------------------------------------------------------

  /// Tap a card to look it up card
  Widget _buildCardReaderCard() {
    return Container(
      width: double.infinity,
      height: 150,
      decoration: BoxDecoration(
        color: AppColors.darkNavy,
        borderRadius: AppRadius.largeRadius,
      ),
      padding: const EdgeInsets.all(AppSpacing.large),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.contactless_outlined,
            color: Colors.white,
            size: 32,
          ),
          SizedBox(height: AppSpacing.semiMedium),
          Text(
            'Tap a card to look it up',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: AppSpacing.xs),
          Text(
            'Shows status, holder and full history',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  /// Reusable Outlined Action Button
  Widget _buildActionButton({
    required IconData icon,
    required Color iconColor,
    required String label,
  }) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.regularRadius,
        border: Border.all(color: AppColors.border, width: 1.5),
      ),
      child: InkWell(
        onTap: () {},
        borderRadius: AppRadius.regularRadius,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.regular),
          child: Row(
            children: [
              Icon(
                icon,
                color: iconColor,
                size: 20,
              ),
              const SizedBox(width: AppSpacing.semiMedium),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.textDark,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
