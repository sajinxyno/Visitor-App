import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/previous_visitor.dart';
import '../models/visitor.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_header.dart';
import '../widgets/previous_visitor_tile.dart';
import '../widgets/punch_card.dart';
import '../widgets/quick_action_button.dart';
import '../widgets/stat_panel.dart';
import '../widgets/visitor_tile.dart';
import '../services/home_service.dart';
import '../models/home_response.dart';
import 'card_stock_screen.dart';
import 'group_checkin_screen.dart';
import 'punch_out_screen.dart';
import 'scan_invite_screen.dart';
import 'visit_details_screen.dart';
import 'visitor_details_screen.dart';
import 'visitor_history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTabIndex = 0; // 0: Inside, 1: Expected, 2: Previous Visitors
  final _searchController = TextEditingController();
  final HomeService _homeService = HomeService();

  HomeResponse? _homeData;
  List<PreviousVisitor> _previousVisitors = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _fetchHomeData();
    _fetchPreviousVisitors();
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

  Future<void> _fetchPreviousVisitors() async {
    try {
      final data = await _homeService.getPreviousVisitors();
      if (!mounted) return;
      setState(() {
        _previousVisitors = data.isNotEmpty ? data : DummyData.previousVisitors;
      });
    } catch (e) {
      debugPrint('PREVIOUS VISITORS API ERROR: $e');
      if (!mounted) return;
      setState(() {
        _previousVisitors = DummyData.previousVisitors;
      });
    }
  }

  List<Visitor> get _filteredCurrentVisitors {
    final list = _homeData?.expectedVisitors ?? DummyData.visitors;
    if (_searchQuery.trim().isEmpty) return list;
    final query = _searchQuery.trim().toLowerCase();
    return list.where((v) {
      return v.name.toLowerCase().contains(query) ||
          v.company.toLowerCase().contains(query) ||
          v.badgeNumber.toLowerCase().contains(query);
    }).toList();
  }

  List<PreviousVisitor> get _filteredPreviousVisitors {
    final list = _previousVisitors.isNotEmpty ? _previousVisitors : DummyData.previousVisitors;
    if (_searchQuery.trim().isEmpty) return list;
    final query = _searchQuery.trim().toLowerCase();
    return list.where((v) {
      final nameMatches = v.fullName.toLowerCase().contains(query);
      final companyMatches = v.hasCompany && v.company!.toLowerCase().contains(query);
      return nameMatches || companyMatches;
    }).toList();
  }

  void _onPreviousVisitorTap(PreviousVisitor visitor) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VisitorHistoryScreen(visitor: visitor),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final stats = _homeData?.counts ?? DummyData.dashboardStats;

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
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const VisitDetailsScreen(),
                                ),
                              );
                            },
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
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const PunchOutScreen(),
                                ),
                              );
                            },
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
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const ScanInviteScreen(),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: AppSpacing.medium),
                            Expanded(
                              child: QuickActionButton(
                                icon: Icons.person_add_outlined,
                                label: 'Group check-in',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const GroupCheckinScreen(),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: AppSpacing.medium),
                            Expanded(
                              child: QuickActionButton(
                                icon: Icons.credit_card_outlined,
                                label: 'Card stock',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const CardStockScreen(),
                                    ),
                                  );
                                },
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
                              // Segmented Tab Selector (3 Tabs)
                              Container(
                                padding: const EdgeInsets.all(AppSpacing.xs),
                                decoration: const BoxDecoration(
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
                                    _buildTabButton(
                                      index: 2,
                                      label: 'Previous Visitors',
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
                                  onChanged: (val) {
                                    setState(() {
                                      _searchQuery = val;
                                    });
                                  },
                                  decoration: InputDecoration(
                                    hintText: _selectedTabIndex == 2
                                        ? 'Name or company...'
                                        : 'Name, mobile or card no.',
                                    hintStyle: const TextStyle(
                                      color: AppColors.textGrey,
                                      fontSize: 13,
                                    ),
                                    prefixIcon: const Icon(
                                      Icons.search,
                                      color: AppColors.textGrey,
                                      size: 18,
                                    ),
                                    suffixIcon: _searchQuery.isNotEmpty
                                        ? IconButton(
                                            icon: const Icon(Icons.clear, size: 16),
                                            onPressed: () {
                                              _searchController.clear();
                                              setState(() {
                                                _searchQuery = '';
                                              });
                                            },
                                          )
                                        : null,
                                    filled: true,
                                    fillColor: AppColors.surface,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.mediumLarge,
                                      vertical: AppSpacing.semiMedium,
                                    ),
                                    border: const OutlineInputBorder(
                                      borderRadius: AppRadius.smallRadius,
                                      borderSide: BorderSide(
                                        color: AppColors.border,
                                      ),
                                    ),
                                    enabledBorder: const OutlineInputBorder(
                                      borderRadius: AppRadius.smallRadius,
                                      borderSide: BorderSide(
                                        color: AppColors.border,
                                      ),
                                    ),
                                    focusedBorder: const OutlineInputBorder(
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

                          // Scrollable Visitor List based on selected tab
                          Expanded(
                            child: _selectedTabIndex == 2
                                ? _buildPreviousVisitorsList()
                                : _buildCurrentVisitorsList(),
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

  Widget _buildCurrentVisitorsList() {
    final visitors = _homeData?.insideVisitors ?? [];
    if (visitors.isEmpty) {
      return const Center(
        child: Text(
          'No visitors found',
          style: AppTextStyles.caption,
        ),
      );
    }
    return ListView.separated(
      itemCount: visitors.length,
      separatorBuilder: (context, index) => const Divider(
        color: AppColors.border,
        height: 1,
        indent: AppSpacing.regular,
        endIndent: AppSpacing.regular,
      ),
      itemBuilder: (context, index) {
        final visitor = visitors[index];
        return VisitorTile(
          visitor: visitor,
          onTap: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => VisitorDetailsScreen(visitor: visitor),
              ),
            );

            if (!mounted) return;

            if (result == true) {
              _fetchHomeData();
            }
          },
        );
      },
    );
  }

  Widget _buildPreviousVisitorsList() {
    final visitors = _filteredPreviousVisitors;
    if (visitors.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.search_off_outlined,
              size: 36,
              color: AppColors.textGrey,
            ),
            const SizedBox(height: AppSpacing.small),
            Text(
              _searchQuery.isNotEmpty
                  ? 'No previous visitors matching "$_searchQuery"'
                  : 'No previous visitors found',
              style: AppTextStyles.caption,
            ),
          ],
        ),
      );
    }
    return ListView.separated(
      itemCount: visitors.length,
      separatorBuilder: (context, index) => const Divider(
        color: AppColors.border,
        height: 1,
        indent: AppSpacing.regular,
        endIndent: AppSpacing.regular,
      ),
      itemBuilder: (context, index) {
        final visitor = visitors[index];
        return PreviousVisitorTile(
          visitor: visitor,
          onTap: _onPreviousVisitorTap,
        );
      },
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
          horizontal: AppSpacing.mediumLarge,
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
            fontSize: 12.5,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

