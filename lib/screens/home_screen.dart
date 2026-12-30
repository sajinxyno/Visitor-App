import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/previous_visitor.dart';
import '../models/visitor.dart';
import '../models/visitor_visit.dart';
import '../theme/app_colors.dart';
import '../widgets/app_header.dart';
import '../widgets/punch_card.dart';
import '../widgets/quick_action_button.dart';
import '../widgets/stat_panel.dart';
import '../services/home_service.dart';
import '../services/auth_service.dart';
import '../models/home_response.dart';
import 'card_stock_screen.dart';
import 'group_checkin_screen.dart';
import 'login_screen.dart';

import 'scan_invite_screen.dart';
import 'visit_details_screen.dart';
import 'visitor_details_screen.dart';
import 'visitor_history_screen.dart';
import 'watchlist_details.dart';
import 'inside_visitors_screen.dart';
import '../models/export_visitor.dart';
import '../services/export_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 0: Inside, 1: Expected, 2: Upcoming, 3: Previous visitors
  int _selectedTabIndex = 0;
  final _searchController = TextEditingController();
  final HomeService _homeService = HomeService();
  final AuthService _authService = AuthService();
  bool _isHomeLoading = true;
  bool _isPreviousVisitorsLoading = true;

  bool _homeLoadFailed = false;
  bool _previousVisitorsLoadFailed = false;

  HomeResponse? _homeData;
  List<PreviousVisitor> _previousVisitors = [];
  String _searchQuery = '';
  DateTime? _selectedPreviousVisitorDate;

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
        _homeLoadFailed = false;
      });
    } catch (e) {
      debugPrint('HOME API ERROR: $e');

      if (!mounted) return;

      setState(() {
        _homeLoadFailed = true;
      });
    } finally {
      if (mounted) {
        setState(() {
          _isHomeLoading = false;
        });
      }
    }
  }

  Future<void> _fetchPreviousVisitors() async {
    try {
      final data = await _homeService.getPreviousVisitors();

      if (!mounted) return;

      setState(() {
        _previousVisitors = data;
        _previousVisitorsLoadFailed = false;
      });
    } catch (e) {
      debugPrint('PREVIOUS VISITORS API ERROR: $e');

      if (!mounted) return;

      setState(() {
        _previousVisitors = [];
        _previousVisitorsLoadFailed = true;
      });
    } finally {
      if (mounted) {
        setState(() {
          _isPreviousVisitorsLoading = false;
        });
      }
    }
  }

  Future<void> _onSignOut() async {
    await _authService.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  List<VisitorVisit> get _filteredInsideVisitors {
    final list = (_homeData?.insideVisitors != null && _homeData!.insideVisitors.isNotEmpty)
        ? _homeData!.insideVisitors
        : DummyData.defaultInsideVisitors;
    if (_searchQuery.trim().isEmpty) return list;
    final query = _searchQuery.trim().toLowerCase();
    return list.where((v) {
      final nameMatches = v.visitorName.toLowerCase().contains(query);
      final companyMatches = v.visitorCompany.toLowerCase().contains(query);
      final hostMatches = v.hostName.toLowerCase().contains(query);
      final cardMatches = v.cardNumber.toLowerCase().contains(query);
      final idMatches = v.idNumber.toLowerCase().contains(query);
      final phoneMatches = v.phone.toLowerCase().contains(query);
      return nameMatches || companyMatches || hostMatches || cardMatches || idMatches || phoneMatches;
    }).toList();
  }

  List<Visitor> get _filteredExpectedVisitors {
    final list = _homeData?.expectedVisitors ?? DummyData.visitors;
    if (_searchQuery.trim().isEmpty) return list;
    final query = _searchQuery.trim().toLowerCase();
    return list.where((v) {
      return v.name.toLowerCase().contains(query) ||
          v.company.toLowerCase().contains(query) ||
          v.hostName.toLowerCase().contains(query) ||
          v.badgeNumber.toLowerCase().contains(query) ||
          v.idNumber.toLowerCase().contains(query);
    }).toList();
  }

  List<PreviousVisitor> get _filteredPreviousVisitors {
    final list = _previousVisitors;

    return list.where((v) {

      // Search filter
      final query = _searchQuery.trim().toLowerCase();

      final nameMatches = v.fullName.toLowerCase().contains(query);
      final companyMatches =
          v.hasCompany && v.company!.toLowerCase().contains(query);
      final idMatches = v.idNumber.toLowerCase().contains(query);
      final phoneMatches = v.phone.toLowerCase().contains(query);

      final matchesSearch = query.isEmpty ||
          nameMatches ||
          companyMatches ||
          idMatches ||
          phoneMatches;

      // Date filter
      final DateTime? visitorDate = DateTime.tryParse(v.lastVisitDate);

      final matchesDate = _selectedPreviousVisitorDate == null ||
          (visitorDate != null &&
              visitorDate.year == _selectedPreviousVisitorDate!.year &&
              visitorDate.month == _selectedPreviousVisitorDate!.month &&
              visitorDate.day == _selectedPreviousVisitorDate!.day);

      return matchesSearch && matchesDate;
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
          // Top Header Bar
          AppHeader(
            onRefresh: () {
              _fetchHomeData();
              _fetchPreviousVisitors();
            },
            onSignOut: _onSignOut,
          ),

          // Main Body Content
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isSmall = constraints.maxWidth < 950;
                final screenPadding = isSmall ? 12.0 : 20.0;
                final gap = isSmall ? 12.0 : 20.0;

                return Padding(
                  padding: EdgeInsets.all(screenPadding),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Left Column: Punch Cards & 4 Quick Actions
                      Expanded(
                        flex: 44,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Punch In Card
                            Expanded(
                              child: PunchCard(
                                title: 'Punch In',
                                subtitle: 'Find an invitation or register a walk-in',
                                icon: Icons.login_rounded,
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
                            SizedBox(height: isSmall ? 10 : 16),

                            // Punch Out Card
                            Expanded(
                              child: PunchCard(
                                title: 'Punch Out',
                                subtitle: 'Find a visitor by name or access card',
                                icon: Icons.logout_rounded,
                                backgroundColor: AppColors.navy,
                                onTap: () async {
                                  final visitors = (
                                      _homeData?.insideVisitors.isNotEmpty == true
                                  )
                                      ? _homeData!.insideVisitors
                                      : DummyData.defaultInsideVisitors;

                                  final result = await Navigator.push<bool>(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => InsideVisitorsScreen(
                                        visitors: visitors,
                                      ),
                                    ),
                                  );

                                  if (!mounted) return;

                                  if (result == true) {
                                    await _fetchHomeData();
                                  }
                                },
                              ),
                            ),
                            SizedBox(height: isSmall ? 10 : 16),

                            // 4 Quick Action Buttons Row
                            Row(
                              children: [
                                Expanded(
                                  child: QuickActionButton(
                                    icon: Icons.grid_view_outlined,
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
                                SizedBox(width: isSmall ? 4 : 8),
                                Expanded(
                                  child: QuickActionButton(
                                    icon: Icons.shield_outlined,
                                    label: 'Watchlist',
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const WatchlistDetailsScreen(),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                SizedBox(width: isSmall ? 4 : 8),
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
                                SizedBox(width: isSmall ? 4 : 8),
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

                      SizedBox(width: gap),

                      // Right Column: Dashboard Stats, Segmented Tabs, Search & Visitor Data Table
                      Expanded(
                        flex: 56,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.border),
                          ),
                          padding: EdgeInsets.all(isSmall ? 12.0 : 20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Stats Panel Header
                              StatPanel(
                                insideNow: stats.insideNow,
                                cardsAtDesk: stats.cardsAtDesk,
                                overstays: stats.overstays,
                                  onExport: _showExportFormatDialog,
                              ),
                              SizedBox(height: isSmall ? 12 : 20),

                              // Tabs & Search Bar (Responsive: Column when small/portrait, Row when large/landscape)
                              isSmall
                                ? Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Container(
                                          padding: const EdgeInsets.all(3),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFF1F5F9),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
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
                                                label: 'Upcoming',
                                              ),
                                              _buildTabButton(
                                                index: 3,
                                                label: 'Previous visitors',
                                              ),
                                              if (_selectedTabIndex == 3) ...[
                                                IconButton(
                                                  onPressed: _selectPreviousVisitorDate,
                                                  icon: const Icon(Icons.calendar_month, size: 18),
                                                  tooltip: 'Filter by date',
                                                ),
                                                if (_selectedPreviousVisitorDate != null)
                                                  IconButton(
                                                    onPressed: () {
                                                      setState(() {
                                                        _selectedPreviousVisitorDate = null;
                                                      });
                                                    },
                                                    icon: const Icon(Icons.close, size: 16),
                                                    tooltip: 'Clear date filter',
                                                  ),
                                              ],
                                            ],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      SizedBox(
                                        height: 38,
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
                                            hintText: 'Name, host or card no.',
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
                                              horizontal: 12,
                                              vertical: 8,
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
                                  )
                                : Row(
                                    children: [
                                      Flexible(
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Container(
                                            padding: const EdgeInsets.all(3),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFF1F5F9),
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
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
                                                  label: 'Upcoming',
                                                ),
                                                _buildTabButton(
                                                  index: 3,
                                                  label: 'Previous visitors',
                                                ),
                                                if (_selectedTabIndex == 3) ...[
                                                  IconButton(
                                                    onPressed: _selectPreviousVisitorDate,
                                                    icon: const Icon(Icons.calendar_month, size: 18),
                                                    tooltip: 'Filter by date',
                                                  ),
                                                  if (_selectedPreviousVisitorDate != null)
                                                    IconButton(
                                                      onPressed: () {
                                                        setState(() {
                                                          _selectedPreviousVisitorDate = null;
                                                        });
                                                      },
                                                      icon: const Icon(Icons.close, size: 16),
                                                      tooltip: 'Clear date filter',
                                                    ),
                                                ],
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: SizedBox(
                                          height: 38,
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
                                              hintText: 'Name, host or card no.',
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
                                                horizontal: 12,
                                                vertical: 8,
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
                                      ),
                                    ],
                                  ),
                          const SizedBox(height: 16),

                          // Table Column Headers
                          _buildTableHeader(),
                          const Divider(height: 1, color: AppColors.border),

                          // Scrollable Data Table List
                          Expanded(
                            child: _buildSelectedTabContent(),
                          ),
                        ],
                      ),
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

  void _showExportFormatDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Export Visitor List'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  Icons.picture_as_pdf,
                  color: Colors.red,
                ),
                title: const Text('PDF'),
                subtitle: const Text('Export as PDF document'),
                onTap: () {
                  Navigator.pop(context);
                  _exportVisitors('pdf');
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.table_chart,
                  color: Colors.green,
                ),
                title: const Text('Excel'),
                subtitle: const Text('Export as Excel spreadsheet'),
                onTap: () {
                  Navigator.pop(context);
                  _exportVisitors('excel');
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.description,
                  color: Colors.blue,
                ),
                title: const Text('CSV'),
                subtitle: const Text('Export as CSV file'),
                onTap: () {
                  Navigator.pop(context);
                  _exportVisitors('csv');
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );
  }


  Future<void> _exportVisitors(String format) async {
    if (_isHomeLoading || _isPreviousVisitorsLoading) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please wait. Visitor data is still loading.'),
        ),
      );
      return;
    }

    if (_homeLoadFailed || _previousVisitorsLoadFailed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to export. Please reload visitor data and try again.',
          ),
        ),
      );
      return;
    }

    try {
      // Fetch every page of previous visitors.
      final allPreviousVisitors =
      await _homeService.getAllPreviousVisitors();

      debugPrint('EXPORT PREVIOUS COUNT: ${allPreviousVisitors.length}');

      if (!mounted) return;

      // Build export using all previous visitor records.
      final visitors = _buildExportVisitors(
        previousVisitors: allPreviousVisitors,
      );

      debugPrint('TOTAL EXPORT COUNT: ${visitors.length}');
      debugPrint(
        'PREVIOUS EXPORT COUNT: ${visitors.where((v) => v.category == 'Previous').length}',
      );

      if (visitors.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No visitor records available to export.'),
          ),
        );
        return;
      }

      if (format == 'csv') {
        await ExportService.exportCsv(visitors);
      } else if (format == 'excel') {
        await ExportService.exportExcel(visitors);
      } else if (format == 'pdf') {
        await ExportService.exportPdf(visitors);
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Export failed: $e')),
      );
    }
  }

  List<ExportVisitor> _buildExportVisitors({
    List<PreviousVisitor>? previousVisitors,
  }) {
    final List<ExportVisitor> exportList = [];

    // 1. Visitors currently inside
    for (final visitor in _homeData?.insideVisitors ?? []) {
      exportList.add(
        ExportVisitor(
          category: 'Inside',
          visitorName: visitor.visitorName,
          company: visitor.visitorCompany,
          hostName: visitor.hostName,
          purpose: visitor.purpose,
          idType: visitor.idType,
          idNumber: visitor.idNumber,
          phone: visitor.phone,
          cardNumber: visitor.cardNumber,
          status: visitor.status,
          visitDate: visitor.punchInDate,
          visitTime: visitor.punchInTime,
          expectedOutTime: visitor.expectedOutTime ?? '',
          punchOutTime: visitor.punchOutTime ?? '',
          floor: visitor.floor,
          tenantName: visitor.tenantName,
          meetingRoom: visitor.meetingRoom ?? '',
          receptionNote: visitor.receptionNote ?? '',
          visitorType: visitor.visitorType,
          duration: visitor.timeInside,
          nationality: visitor.nationality,
          dateOfBirth: visitor.dateOfBirth,
          idExpiry: visitor.idExpiry,
          exitRating: visitor.exitRating?.toString() ?? '',
          exitComment: visitor.exitComment ?? '',
          idCollectionStatus: visitor.idCollected ? 'Collected' : 'Not collected',
        ),
      );
    }

    // 2. Expected visitors
    for (final visitor in _homeData?.expectedVisitors ?? []) {
      exportList.add(
        ExportVisitor(
          category: 'Expected',
          visitorName: visitor.name,
          company: visitor.company,
          hostName: visitor.hostName,
          purpose: visitor.purpose,
          idType: visitor.idType,
          idNumber: visitor.idNumber,
          phone: visitor.phone,
          status: 'Expected',
          visitDate: visitor.expectedAt,
          visitTime: visitor.expectedAt,
          floor: visitor.floor,
          tenantName: visitor.tenantName,
          meetingRoom: visitor.meetingRoom,
          receptionNote: visitor.receptionNote,
          visitorType: visitor.visitorType,
          duration: visitor.duration,
          nationality: visitor.nationality,
          dateOfBirth: visitor.dateOfBirth,
          idExpiry: visitor.idExpiry,
        ),
      );
    }

    // 3. Previous visitors
    for (final visitor in previousVisitors ?? _previousVisitors) {
      exportList.add(
        ExportVisitor(
          category: 'Previous',
          visitorName: visitor.fullName,
          company: visitor.company ?? '',
          idType: visitor.idType,
          idNumber: visitor.idNumber,
          phone: visitor.phone,
          status: 'Completed',
          visitDate: visitor.lastVisitDate,
        ),
      );
    }

    return exportList;
  }



  Future<void> _selectPreviousVisitorDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedPreviousVisitorDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _selectedPreviousVisitorDate = picked;
      });
    }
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
          horizontal: 12,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.textDark : AppColors.textGrey,
            fontSize: 12.5,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: const Row(
        children: [
          Expanded(
            flex: 36,
            child: Text(
              'Visitor',
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            flex: 16,
            child: Text(
              'ID type',
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            flex: 18,
            child: Text(
              'ID number',
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            flex: 18,
            child: Text(
              'Phone',
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            flex: 12,
            child: Text(
              'Visit',
              textAlign: TextAlign.end,
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedTabContent() {
    switch (_selectedTabIndex) {
      case 0:
        return _buildInsideVisitorsList();
      case 1:
      case 2:
        return _buildExpectedVisitorsList();
      case 3:
        return _buildPreviousVisitorsList();
      default:
        return _buildInsideVisitorsList();
    }
  }

  Widget _buildInsideVisitorsList() {
    final visitors = _filteredInsideVisitors;
    if (visitors.isEmpty) {
      return const Center(
        child: Text(
          'No visitors found',
          style: TextStyle(color: AppColors.textGrey, fontSize: 13),
        ),
      );
    }

    return ListView.separated(
      itemCount: visitors.length,
      separatorBuilder: (context, index) => const Divider(
        color: AppColors.border,
        height: 1,
      ),
      itemBuilder: (context, index) {
        final visitor = visitors[index];
        final subtitleParts = [
          if (visitor.visitorCompany.isNotEmpty) visitor.visitorCompany,
          if (visitor.hostName.isNotEmpty) visitor.hostName,
          if (visitor.purpose.isNotEmpty) visitor.purpose,
        ];
        final subtitleText = subtitleParts.join(' · ');

        return InkWell(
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                // Visitor Column
                Expanded(
                  flex: 36,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        visitor.visitorName,
                        style: const TextStyle(
                          color: AppColors.textDark,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitleText.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitleText,
                          style: const TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 11.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),

                // ID type
                Expanded(
                  flex: 16,
                  child: Text(
                    visitor.idType.isNotEmpty ? visitor.idType : 'National ID',
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 12.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // ID number
                Expanded(
                  flex: 18,
                  child: Text(
                    visitor.idNumber.isNotEmpty
                        ? visitor.idNumber
                        : (visitor.cardNumber.isNotEmpty ? visitor.cardNumber : '—'),
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 12.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // Phone
                Expanded(
                  flex: 18,
                  child: Text(
                    visitor.phone.isNotEmpty ? visitor.phone : '—',
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 12.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // Visit (Status & Time)
                Expanded(
                  flex: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        visitor.overstay ? 'Overstay' : 'Inside',
                        style: TextStyle(
                          color: visitor.overstay ? AppColors.warning : AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        visitor.punchInTime.isNotEmpty ? visitor.punchInTime : '13:30',
                        style: const TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildExpectedVisitorsList() {
    final visitors = _filteredExpectedVisitors;
    if (visitors.isEmpty) {
      return const Center(
        child: Text(
          'No expected visitors found',
          style: TextStyle(color: AppColors.textGrey, fontSize: 13),
        ),
      );
    }

    return ListView.separated(
      itemCount: visitors.length,
      separatorBuilder: (context, index) => const Divider(
        color: AppColors.border,
        height: 1,
      ),
      itemBuilder: (context, index) {
        final visitor = visitors[index];
        final subtitleParts = [
          if (visitor.company.isNotEmpty) visitor.company,
          if (visitor.hostName.isNotEmpty) visitor.hostName,
        ];
        final subtitleText = subtitleParts.join(' · ');

        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const VisitDetailsScreen(),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                // Visitor Column
                Expanded(
                  flex: 36,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        visitor.name,
                        style: const TextStyle(
                          color: AppColors.textDark,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitleText.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitleText,
                          style: const TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 11.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),

                // ID type
                Expanded(
                  flex: 16,
                  child: Text(
                    visitor.idType,
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 12.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // ID number
                Expanded(
                  flex: 18,
                  child: Text(
                    visitor.idNumber.isNotEmpty
                        ? visitor.idNumber
                        : (visitor.badgeNumber.isNotEmpty ? visitor.badgeNumber : '—'),
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 12.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // Phone
                Expanded(
                  flex: 18,
                  child: Text(
                    visitor.phone.isNotEmpty ? visitor.phone : '—',
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 12.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // Visit (Status & Duration)
                Expanded(
                  flex: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Expected',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        visitor.duration.isNotEmpty ? visitor.duration : '—',
                        style: const TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPreviousVisitorsList() {
    if (_isPreviousVisitorsLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
        ),
      );
    }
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
            const SizedBox(height: 8),
            Text(
              _searchQuery.isNotEmpty
                  ? 'No previous visitors matching "$_searchQuery"'
                  : 'No previous visitors found',
              style: const TextStyle(color: AppColors.textGrey, fontSize: 13),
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
      ),
      itemBuilder: (context, index) {
        final visitor = visitors[index];

        return InkWell(
          onTap: () => _onPreviousVisitorTap(visitor),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                // Visitor Column
                Expanded(
                  flex: 36,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        visitor.fullName,
                        style: const TextStyle(
                          color: AppColors.textDark,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (visitor.hasCompany) ...[
                        const SizedBox(height: 2),
                        Text(
                          visitor.company!,
                          style: const TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 11.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),

                // ID type
                Expanded(
                  flex: 16,
                  child: Text(
                    visitor.idType,
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 12.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // ID number
                Expanded(
                  flex: 18,
                  child: Text(
                    visitor.idNumber.isNotEmpty ? visitor.idNumber : '—',
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 12.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // Phone
                Expanded(
                  flex: 18,
                  child: Text(
                    visitor.phone.isNotEmpty ? visitor.phone : '—',
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 12.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // Visit (Last Visit Date)
                Expanded(
                  flex: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Completed',
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        visitor.formattedLastVisitDate,
                        style: const TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
