import 'package:flutter/material.dart';
import '../models/watchlist_entry.dart';
import '../services/home_service.dart';
import '../theme/app_colors.dart';

/// Clean, modern Watchlist Management screen for landscape tablet layout.
/// Displays all watchlisted people in a vertical scrollable list with individual
/// visitor details and a dedicated Remove button per row.
class WatchlistDetailsScreen extends StatefulWidget {
  const WatchlistDetailsScreen({super.key});

  @override
  State<WatchlistDetailsScreen> createState() => _WatchlistDetailsScreenState();
}

class _WatchlistDetailsScreenState extends State<WatchlistDetailsScreen> {
  final HomeService _homeService = HomeService();
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = true;
  dynamic _deletingEntryId;
  String? _errorMessage;
  List<WatchlistEntry> _entries = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _fetchWatchlist();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchWatchlist() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final entries = await _homeService.getWatchlist();
      if (!mounted) return;

      setState(() {
        _entries = entries;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('WATCHLIST API ERROR: $e');
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Failed to load watchlist entries: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _deleteWatchlistEntry(dynamic entryId, String visitorName) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          'Remove from Watchlist',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Are you sure you want to remove "$visitorName" from the watchlist? This action cannot be undone.',
          style: const TextStyle(
            color: AppColors.textDark,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: AppColors.textGrey,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.danger,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Remove',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() {
      _deletingEntryId = entryId;
    });

    try {
      await _homeService.deleteWatchlistEntry(entryId);
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Watchlist entry for "$visitorName" removed successfully'),
          backgroundColor: AppColors.primary,
          duration: const Duration(seconds: 3),
        ),
      );

      await _fetchWatchlist();
    } catch (e) {
      debugPrint('DELETE WATCHLIST API ERROR: $e');
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to remove watchlist entry: $e'),
          backgroundColor: AppColors.danger,
          duration: const Duration(seconds: 4),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _deletingEntryId = null;
        });
      }
    }
  }

  List<WatchlistEntry> get _filteredEntries {
    if (_searchQuery.trim().isEmpty) return _entries;
    final query = _searchQuery.trim().toLowerCase();
    return _entries.where((entry) {
      final nameMatches = entry.visitorName.toLowerCase().contains(query);
      final idMatches = entry.idNumber.toLowerCase().contains(query);
      final hostMatches = entry.askedFor.toLowerCase().contains(query);
      final reasonMatches = entry.reason.toLowerCase().contains(query);
      return nameMatches || idMatches || hostMatches || reasonMatches;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Top Header Bar
          _buildHeaderBar(),

          // Main Scrollable List Area
          Expanded(
            child: _buildBodyContent(),
          ),
        ],
      ),
    );
  }

  /// Clean Top Header Bar with Back Button, Title, Badge Counter, Search & Refresh
  Widget _buildHeaderBar() {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        children: [
          // Back Button
          IconButton(
            icon: const Icon(
              Icons.arrow_back,
              color: AppColors.textDark,
              size: 22,
            ),
            onPressed: () => Navigator.pop(context),
            tooltip: 'Back',
          ),
          const SizedBox(width: 8),

          // Watchlist Shield Icon
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.dangerSoft,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.dangerBorder.withValues(alpha: 0.5)),
            ),
            child: const Icon(
              Icons.shield_outlined,
              color: AppColors.danger,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),

          // Title & Total Badge Counter
          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Flexible(
                  child: Text(
                    'Watchlist Management',
                    style: TextStyle(
                      color: AppColors.textDark,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.dangerSoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${_entries.length} ${_entries.length == 1 ? 'entry' : 'entries'}',
                    style: const TextStyle(
                      color: AppColors.danger,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),
          const Spacer(),

          // Search Field
          SizedBox(
            width: 240,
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
                hintText: 'Search by name, ID or host...',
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
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.border),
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
          const SizedBox(width: 12),

          // Refresh Button
          IconButton(
            icon: const Icon(
              Icons.refresh,
              color: AppColors.textDark,
              size: 20,
            ),
            onPressed: _fetchWatchlist,
            tooltip: 'Refresh watchlist',
          ),
        ],
      ),
    );
  }

  Widget _buildBodyContent() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
            SizedBox(height: 16),
            Text(
              'Loading watchlist entries...',
              style: TextStyle(
                color: AppColors.textGrey,
                fontSize: 14,
              ),
            ),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 48,
              color: AppColors.danger,
            ),
            const SizedBox(height: 12),
            Text(
              _errorMessage!,
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _fetchWatchlist,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.refresh, color: Colors.white, size: 18),
              label: const Text(
                'Retry',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      );
    }

    final filtered = _filteredEntries;

    if (filtered.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.verified_user_outlined,
              size: 56,
              color: AppColors.primary,
            ),
            const SizedBox(height: 16),
            Text(
              _searchQuery.isNotEmpty
                  ? 'No entries matching "$_searchQuery"'
                  : 'No watchlist entries found',
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _searchQuery.isNotEmpty
                  ? 'Try searching with a different name, ID number or host.'
                  : 'The reception watchlist is currently empty.',
              style: const TextStyle(
                color: AppColors.textGrey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: _fetchWatchlist,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Refresh watchlist'),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ListView.separated(
        itemCount: filtered.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final entry = filtered[index];
          return _buildWatchlistCard(entry);
        },
      ),
    );
  }

  /// Individual Vertical Watchlist Entry Card
  Widget _buildWatchlistCard(WatchlistEntry entry) {
    final isDeletingThis = _deletingEntryId == entry.id;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Visitor Photo Box
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.neutralLight,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: entry.photoUrl != null && entry.photoUrl!.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      entry.photoUrl!,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.person,
                        size: 32,
                        color: AppColors.textGrey,
                      ),
                    ),
                  )
                : const Icon(
                    Icons.person_outline,
                    size: 32,
                    color: AppColors.textGrey,
                  ),
          ),
          const SizedBox(width: 16),

          // Visitor Info Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Visitor Name & ID Type Badge
                Row(
                  children: [
                    Text(
                      entry.visitorName,
                      style: const TextStyle(
                        color: AppColors.textDark,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceSubtle,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Text(
                        entry.idType.isNotEmpty ? entry.idType : 'ID',
                        style: const TextStyle(
                          color: AppColors.textDark,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                // ID Number & Host Info Row
                Row(
                  children: [
                    const Icon(
                      Icons.badge_outlined,
                      size: 14,
                      color: AppColors.textGrey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'ID Number: ${entry.idNumber}',
                      style: const TextStyle(
                        color: AppColors.textDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Icon(
                      Icons.meeting_room_outlined,
                      size: 14,
                      color: AppColors.textGrey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Asked for: ${entry.askedFor}',
                      style: const TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),

                if (entry.reason.isNotEmpty) ...[
                  const SizedBox(height: 8),

                  // Reason for being added to watchlist
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.dangerSoft,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: AppColors.dangerBorder.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      'Reason: ${entry.reason}',
                      style: const TextStyle(
                        color: AppColors.danger,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 16),

          // Remove Button on the right side of this row
          SizedBox(
            height: 40,
            child: OutlinedButton.icon(
              onPressed: isDeletingThis
                  ? null
                  : () => _deleteWatchlistEntry(entry.id, entry.visitorName),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.dangerBorder),
                backgroundColor: AppColors.dangerSoft,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 14),
              ),
              icon: isDeletingThis
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.danger),
                      ),
                    )
                  : const Icon(
                      Icons.delete_outline_rounded,
                      color: AppColors.danger,
                      size: 18,
                    ),
              label: Text(
                isDeletingThis ? 'Removing...' : 'Remove',
                style: const TextStyle(
                  color: AppColors.danger,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
