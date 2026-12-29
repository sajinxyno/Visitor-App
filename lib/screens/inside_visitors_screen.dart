
import 'package:flutter/material.dart';

import '../models/visitor_visit.dart';
import '../theme/app_colors.dart';
import 'visitor_details_screen.dart';

class InsideVisitorsScreen extends StatefulWidget {
  final List<VisitorVisit> visitors;

  const InsideVisitorsScreen({
    super.key,
    required this.visitors,
  });

  @override
  State<InsideVisitorsScreen> createState() =>
      _InsideVisitorsScreenState();
}

class _InsideVisitorsScreenState extends State<InsideVisitorsScreen> {
  final TextEditingController _searchController =
  TextEditingController();

  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<VisitorVisit> get _filteredVisitors {
    final query = _searchQuery.trim().toLowerCase();

    if (query.isEmpty) return widget.visitors;

    return widget.visitors.where((visitor) {
      return visitor.visitorName.toLowerCase().contains(query) ||
          visitor.visitorCompany.toLowerCase().contains(query) ||
          visitor.hostName.toLowerCase().contains(query) ||
          visitor.cardNumber.toLowerCase().contains(query) ||
          visitor.idNumber.toLowerCase().contains(query) ||
          visitor.phone.toLowerCase().contains(query);
    }).toList();
  }

  Future<void> _openVisitorDetails(VisitorVisit visitor) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => VisitorDetailsScreen(
          visitor: visitor,
        ),
      ),
    );

    if (!mounted) return;

    // A successful checkout should return to HomeScreen
    // and refresh the inside visitors list.
    if (result == true) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final visitors = _filteredVisitors;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.textDark,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Inside Visitors',
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Select a visitor to proceed with punch out',
              style: TextStyle(
                color: AppColors.textGrey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Visitor count
            Text(
              '${widget.visitors.length} visitors currently inside',
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 16),

            // Search field
            SizedBox(
              height: 44,
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search name, host or card number',
                  hintStyle: const TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 13,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.textGrey,
                    size: 20,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear, size: 18),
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

            const SizedBox(height: 16),

            // Visitor list
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.border,
                  ),
                ),
                child: visitors.isEmpty
                    ? Center(
                  child: Text(
                    widget.visitors.isEmpty
                        ? 'No visitors are currently inside'
                        : 'No matching visitors found',
                    style: const TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 13,
                    ),
                  ),
                )
                    : ListView.separated(
                  itemCount: visitors.length,
                  separatorBuilder: (context, index) =>
                  const Divider(
                    height: 1,
                    color: AppColors.border,
                  ),
                  itemBuilder: (context, index) {
                    final visitor = visitors[index];

                    final subtitleParts = [
                      if (visitor.visitorCompany.isNotEmpty)
                        visitor.visitorCompany,
                      if (visitor.hostName.isNotEmpty)
                        'Host: ${visitor.hostName}',
                      if (visitor.purpose.isNotEmpty)
                        visitor.purpose,
                    ];

                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: CircleAvatar(
                        backgroundColor: AppColors.primaryLight,
                        child: Text(
                          visitor.visitorName.isNotEmpty
                              ? visitor.visitorName[0].toUpperCase()
                              : '?',
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      title: Text(
                        visitor.visitorName,
                        style: const TextStyle(
                          color: AppColors.textDark,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          subtitleParts.join(' · '),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AppColors.textGrey,
                      ),
                      onTap: () {
                        _openVisitorDetails(visitor);
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
