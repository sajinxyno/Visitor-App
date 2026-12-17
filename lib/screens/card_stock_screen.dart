import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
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
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Top Row: 4 Metric Cards
                  _buildMetricCardsRow(),

                  const SizedBox(height: 20),

                  // Lower Section: Table Card (Left) & Quick Actions (Right)
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Column Card: Table & Filter Pills
                        Expanded(
                          flex: 70,
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColors.border),
                            ),
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Filter Pills Row
                                _buildFilterPillsRow(),

                                const SizedBox(height: 16),

                                // Table Header Row
                                _buildTableHeaderRow(),

                                const SizedBox(height: 10),
                                const Divider(
                                  color: AppColors.border,
                                  height: 1,
                                ),
                                const SizedBox(height: 10),

                                // Scrollable Table List with Always-Visible Thin Scrollbar
                                Expanded(
                                  child: Scrollbar(
                                    controller: _tableScrollController,
                                    thumbVisibility: true,
                                    thickness: 4,
                                    radius: const Radius.circular(2),
                                    child: ListView.separated(
                                      controller: _tableScrollController,
                                      physics:
                                          const AlwaysScrollableScrollPhysics(),
                                      padding:
                                          const EdgeInsets.only(right: 12),
                                      itemCount: DummyData.cardStockItems.length,
                                      separatorBuilder: (context, index) =>
                                          const Divider(
                                        color: Color(0xFFF1F5F9),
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

                        const SizedBox(width: 20),

                        // Right Column: Card Look Up Reader & Action Buttons
                        SizedBox(
                          width: 340,
                          child: Column(
                            children: [
                              // Dark Navy Card Reader Card
                              _buildCardReaderCard(),

                              const SizedBox(height: 14),

                              // 4 Quick Action Buttons
                              _buildActionButton(
                                icon: Icons.add,
                                iconColor: AppColors.primary,
                                label: 'Add card to stock',
                              ),
                              const SizedBox(height: 10),
                              _buildActionButton(
                                icon: Icons.error_outline,
                                iconColor: AppColors.warning,
                                label: 'Mark lost or damaged',
                              ),
                              const SizedBox(height: 10),
                              _buildActionButton(
                                icon: Icons.sync,
                                iconColor: AppColors.primary,
                                label: 'Move cards to another desk',
                              ),
                              const SizedBox(height: 10),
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
        const SizedBox(width: 16),
        Expanded(
          child: _buildMetricCard(
            label: 'Issued now',
            value: DummyData.issuedCardsCount,
            valueColor: AppColors.textDark,
            subtitle: 'With visitors inside',
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildMetricCard(
            label: 'Not returned',
            value: DummyData.notReturnedCardsCount,
            valueColor: AppColors.warning,
            subtitle: 'Auto-disabled',
          ),
        ),
        const SizedBox(width: 16),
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
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textGrey,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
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
            style: const TextStyle(
              color: AppColors.textGrey,
              fontSize: 11,
            ),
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
      spacing: 10,
      runSpacing: 10,
      children: List.generate(_filters.length, (index) {
        final isSelected = _selectedFilterIndex == index;
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedFilterIndex = index;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : Colors.white,
              borderRadius: BorderRadius.circular(20),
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
      padding: const EdgeInsets.symmetric(vertical: 12),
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
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // Access
          SizedBox(
            width: 180,
            child: Text(
              item.access,
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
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
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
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
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(20),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.contactless_outlined,
            color: Colors.white,
            size: 32,
          ),
          SizedBox(height: 10),
          Text(
            'Tap a card to look it up',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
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
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border, width: 1.5),
      ),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Icon(
                icon,
                color: iconColor,
                size: 20,
              ),
              const SizedBox(width: 10),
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
