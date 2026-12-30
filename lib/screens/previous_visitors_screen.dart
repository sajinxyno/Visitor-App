import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/previous_visitor.dart';
import '../services/home_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_header.dart';
import '../widgets/previous_visitor_tile.dart';
import 'visitor_history_screen.dart';

/// Screen UI mockup and implementation for the Previous Visitors list.
/// Designed for tablet form-factor and matches the app's corporate theme.
class PreviousVisitorsScreen extends StatefulWidget {
  final ValueChanged<PreviousVisitor>? onVisitorSelected;

  const PreviousVisitorsScreen({
    super.key,
    this.onVisitorSelected,
  });

  @override
  State<PreviousVisitorsScreen> createState() => _PreviousVisitorsScreenState();
}

class _PreviousVisitorsScreenState extends State<PreviousVisitorsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final HomeService _homeService = HomeService();

  List<PreviousVisitor> _visitors = [];
  bool _isLoading = false;
  String _searchQuery = '';
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _fetchPreviousVisitors();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchPreviousVisitors() async {
    setState(() => _isLoading = true);
    try {
      final data = await _homeService.getPreviousVisitors();
      if (!mounted) return;
      setState(() {
        _visitors = data.isNotEmpty ? data : DummyData.previousVisitors;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Previous Visitors API error: $e');
      if (!mounted) return;
      // Fallback to dummy data for seamless preview & offline operation
      setState(() {
        _visitors = DummyData.previousVisitors;
        _isLoading = false;
      });
    }
  }

  List<PreviousVisitor> get _filteredVisitors {
    return _visitors.where((v) {
      // Existing name/company search
      final query = _searchQuery.trim().toLowerCase();

      final nameMatches = v.fullName.toLowerCase().contains(query);
      final companyMatches =
          v.hasCompany && v.company!.toLowerCase().contains(query);

      final matchesSearch =
          query.isEmpty || nameMatches || companyMatches;

      // Calendar date filter
      final matchesDate = _selectedDate == null ||
          v.lastVisitDate ==
              '${_selectedDate!.year.toString().padLeft(4, '0')}-'
                  '${_selectedDate!.month.toString().padLeft(2, '0')}-'
                  '${_selectedDate!.day.toString().padLeft(2, '0')}';

      return matchesSearch && matchesDate;
    }).toList();
  }

  void _onVisitorTap(PreviousVisitor visitor) {
    if (widget.onVisitorSelected != null) {
      widget.onVisitorSelected!(visitor);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => VisitorHistoryScreen(visitor: visitor),
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header Bar
          const AppHeader(),

          // Main Screen Content Container
          Expanded(
            child: Padding(
              padding: AppSpacing.paddingScreen,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: AppRadius.largeRadius,
                  border: Border.all(color: AppColors.border),
                ),
                padding: const EdgeInsets.all(AppSpacing.large),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Title & Search Field Section
                    Row(
                      children: [
                        const Text(
                          'Previous Visitors',
                          style: AppTextStyles.sectionTitle,
                        ),
                        const SizedBox(width: AppSpacing.medium),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.small,
                            vertical: AppSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            borderRadius: AppRadius.circularRadius,
                          ),
                          child: Text(
                            '${_filteredVisitors.length}',
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Spacer(),

                        // Calendar Filter Button
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Filter by date',
                              icon: const Icon(
                                Icons.calendar_month_outlined,
                                color: AppColors.primary,
                              ),
                              onPressed: () async {
                                final pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: _selectedDate ?? DateTime.now(),
                                  firstDate: DateTime(2020),
                                  lastDate: DateTime.now(),
                                );

                                if (pickedDate != null) {
                                  setState(() {
                                    _selectedDate = pickedDate;
                                  });
                                }
                              },
                            ),

                            if (_selectedDate != null)
                              IconButton(
                                tooltip: 'Clear date filter',
                                icon: const Icon(
                                  Icons.close,
                                  color: AppColors.textGrey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _selectedDate = null;
                                  });
                                },
                              ),
                          ],
                        ),

                        // Search Bar Widget
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 320),
                          child: SizedBox(
                            width: 240,
                            child: TextField(
                              controller: _searchController,
                              style: AppTextStyles.inputText,
                              onChanged: (val) {
                                setState(() {
                                  _searchQuery = val;
                                });
                              },
                              decoration: InputDecoration(
                                hintText: 'Search by name or company...',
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
                                  borderSide: BorderSide(color: AppColors.border),
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderRadius: AppRadius.smallRadius,
                                  borderSide: BorderSide(color: AppColors.border),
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
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.regular),

                    // Selected Date Label
                    if (_selectedDate != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.small),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.calendar_today_outlined,
                              size: 15,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: AppSpacing.small),
                            Text(
                              'Showing visitors for '
                                  '${_selectedDate!.day.toString().padLeft(2, '0')}/'
                                  '${_selectedDate!.month.toString().padLeft(2, '0')}/'
                                  '${_selectedDate!.year}',
                              style: AppTextStyles.caption.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),


                    // Divider
                    const Divider(color: AppColors.border, height: 1),
                    const SizedBox(height: AppSpacing.small),

                    // Scrollable List or Empty / Loading State
                    Expanded(
                      child: _isLoading
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                              ),
                            )
                          : _filteredVisitors.isEmpty
                              ? _buildEmptyState()
                              : ListView.separated(
                                  itemCount: _filteredVisitors.length,
                                  separatorBuilder: (context, index) =>
                                      const Divider(
                                    color: AppColors.border,
                                    height: 1,
                                    indent: AppSpacing.regular,
                                    endIndent: AppSpacing.regular,
                                  ),
                                  itemBuilder: (context, index) {
                                    final visitor = _filteredVisitors[index];
                                    return PreviousVisitorTile(
                                      visitor: visitor,
                                      onTap: _onVisitorTap,
                                    );
                                  },
                                ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.search_off_outlined,
            size: 48,
            color: AppColors.textGrey,
          ),
          const SizedBox(height: AppSpacing.medium),
          Text(
            _searchQuery.isNotEmpty
                ? 'No previous visitors matching "$_searchQuery"'
                : 'No previous visitors found',
            style: AppTextStyles.cardHeading,
          ),
          const SizedBox(height: AppSpacing.xs),
          const Text(
            'Try checking the visitor name or company spelling',
            style: AppTextStyles.caption,
          ),
        ],
      ),
    );
  }
}
