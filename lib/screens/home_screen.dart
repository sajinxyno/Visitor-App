import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../widgets/app_header.dart';
import '../widgets/punch_card.dart';
import '../widgets/quick_action_button.dart';
import '../widgets/stat_panel.dart';
import '../widgets/visitor_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTabIndex = 0; // 0: Inside, 1: Expected
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stats = DummyData.dashboardStats;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header Bar
          const AppHeader(),

          // Main Body Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Left Column: Punch In / Punch Out & Quick Actions
                  Expanded(
                    flex: 46,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Punch In Card
                        Expanded(
                          child: PunchCard(
                            title: 'Punch In',
                            subtitle:
                                'Scan Qatar ID or passport to register a visitor',
                            icon: Icons.login,
                            backgroundColor: AppColors.primary,
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Punch Out Card
                        Expanded(
                          child: PunchCard(
                            title: 'Punch Out',
                            subtitle:
                                'Tap the access card, scan the ID or the badge QR',
                            icon: Icons.logout,
                            backgroundColor: AppColors.navy,
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Quick Action Buttons Row
                        Row(
                          children: [
                            Expanded(
                              child: QuickActionButton(
                                icon: Icons.qr_code_scanner_outlined,
                                label: 'Scan invite QR',
                                onTap: () {},
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: QuickActionButton(
                                icon: Icons.person_add_outlined,
                                label: 'Group check-in',
                                onTap: () {},
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: QuickActionButton(
                                icon: Icons.credit_card_outlined,
                                label: 'Card stock',
                                onTap: () {},
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 24),

                  // Right Column: Visitor Stats, Tabs, Search & Scrollable List
                  Expanded(
                    flex: 54,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          // Stats Header Panel
                          StatPanel(
                            insideNow: stats.insideNow,
                            cardsAtDesk: stats.cardsAtDesk,
                            overstays: stats.overstays,
                          ),
                          const SizedBox(height: 16),

                          // Tabs & Search Bar Row
                          Row(
                            children: [
                              // Segmented Tab Selector
                              Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: AppColors.background,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    _buildTabButton(
                                      index: 0,
                                      label: 'Inside (${stats.insideNow})',
                                    ),
                                    _buildTabButton(
                                      index: 1,
                                      label: 'Expected (${stats.expected})',
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),

                              // Search Bar
                              Expanded(
                                child: TextField(
                                  controller: _searchController,
                                  style: const TextStyle(
                                    color: AppColors.textDark,
                                    fontSize: 13,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Name, mobile or card no.',
                                    hintStyle: const TextStyle(
                                      color: AppColors.textGrey,
                                      fontSize: 13,
                                    ),
                                    prefixIcon: const Icon(
                                      Icons.search,
                                      color: AppColors.textGrey,
                                      size: 18,
                                    ),
                                    filled: true,
                                    fillColor: AppColors.surface,
                                    contentPadding:
                                        const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 10,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: AppColors.border,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: AppColors.border,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: AppColors.primary,
                                        width: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // Scrollable Visitor List
                          Expanded(
                            child: ListView.separated(
                              itemCount: DummyData.visitors.length,
                              separatorBuilder: (context, index) => const Divider(
                                color: AppColors.border,
                                height: 1,
                                indent: 16,
                                endIndent: 16,
                              ),
                              itemBuilder: (context, index) {
                                return VisitorTile(
                                  visitor: DummyData.visitors[index],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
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

  Widget _buildTabButton({required int index, required String label}) {
    final isSelected = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTabIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.textDark : AppColors.textGrey,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
