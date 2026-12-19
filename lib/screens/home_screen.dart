import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../widgets/app_header.dart';
import '../widgets/punch_card.dart';
import '../widgets/quick_action_button.dart';
import '../widgets/stat_panel.dart';
import '../widgets/visitor_tile.dart';
import '../services/home_service.dart';
import '../models/home_response.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTabIndex = 0; // 0: Inside, 1: Expected
  final _searchController = TextEditingController();
  final HomeService _homeService = HomeService();

  HomeResponse? _homeData;


  @override
  void initState() {
    super.initState();
    _fetchHomeData();
  }



  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchHomeData() async {
    try {
      final response = await _homeService.getHomeData();

      if (!mounted) return;

      setState(() {
        _homeData = response;
      });
    } catch (e) {
      debugPrint('HOME API ERROR: $e');
    }
  }



  @override
  Widget build(BuildContext context) {
    final stats = _homeData?.counts ?? DummyData.dashboardStats;
    final visitors = _homeData?.expectedVisitors ?? DummyData.visitors;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header Bar
          const AppHeader(),

          // Main Body Content
          Expanded(
            child: Padding(
              padding: AppSpacing.paddingScreen,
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
                        const SizedBox(height: AppSpacing.regular),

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
                        const SizedBox(height: AppSpacing.regular),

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
                            const SizedBox(width: AppSpacing.medium),
                            Expanded(
                              child: QuickActionButton(
                                icon: Icons.person_add_outlined,
                                label: 'Group check-in',
                                onTap: () {},
                              ),
                            ),
                            const SizedBox(width: AppSpacing.medium),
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

                  const SizedBox(width: AppSpacing.extraLarge),

                  // Right Column: Visitor Stats, Tabs, Search & Scrollable List
                  Expanded(
                    flex: 54,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: AppRadius.largeRadius,
                        border: Border.all(color: AppColors.border),
                      ),
                      padding: const EdgeInsets.all(AppSpacing.large),
                      child: Column(
                        children: [
                          // Stats Header Panel
                          StatPanel(
                            insideNow: stats.insideNow,
                            cardsAtDesk: stats.cardsAtDesk,
                            overstays: stats.overstays,
                          ),
                          const SizedBox(height: AppSpacing.regular),

                          // Tabs & Search Bar Row
                          Row(
                            children: [
                              // Segmented Tab Selector
                              Container(
                                padding: const EdgeInsets.all(AppSpacing.xs),
                                decoration: BoxDecoration(
                                  color: AppColors.background,
                                  borderRadius: AppRadius.smallRadius,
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
                              const SizedBox(width: AppSpacing.regular),

                              // Search Bar
                              Expanded(
                                child: TextField(
                                  controller: _searchController,
                                  style: const TextStyle(
                                    color: AppColors.textDark,
                                    fontSize: 13,
                                  ),
                                  decoration: const InputDecoration(
                                    hintText: 'Name, mobile or card no.',
                                    hintStyle: TextStyle(
                                      color: AppColors.textGrey,
                                      fontSize: 13,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.search,
                                      color: AppColors.textGrey,
                                      size: 18,
                                    ),
                                    filled: true,
                                    fillColor: AppColors.surface,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: AppSpacing.mediumLarge,
                                      vertical: AppSpacing.semiMedium,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: AppRadius.smallRadius,
                                      borderSide: BorderSide(
                                        color: AppColors.border,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: AppRadius.smallRadius,
                                      borderSide: BorderSide(
                                        color: AppColors.border,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: AppRadius.smallRadius,
                                      borderSide: BorderSide(
                                        color: AppColors.primary,
                                        width: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.medium),

                          // Scrollable Visitor List
                          Expanded(
                            child: ListView.separated(
                              itemCount: visitors.length,
                              separatorBuilder: (context, index) => const Divider(
                                color: AppColors.border,
                                height: 1,
                                indent: AppSpacing.regular,
                                endIndent: AppSpacing.regular,
                              ),
                              itemBuilder: (context, index) {
                                return VisitorTile(
                                  visitor: visitors[index],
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
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.regular,
          vertical: AppSpacing.small,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.surface : Colors.transparent,
          borderRadius: AppRadius.xsRadius,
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
