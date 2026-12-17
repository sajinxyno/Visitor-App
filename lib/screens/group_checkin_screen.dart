import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../widgets/screen_header.dart';

class GroupCheckinScreen extends StatefulWidget {
  const GroupCheckinScreen({super.key});

  @override
  State<GroupCheckinScreen> createState() => _GroupCheckinScreenState();
}

class _GroupCheckinScreenState extends State<GroupCheckinScreen> {
  late final TextEditingController _groupNameController;
  late final ScrollController _membersScrollController;

  String _selectedOffice = DummyData.sampleOffice;
  String _selectedHost = DummyData.sampleHost;
  String _selectedPurpose = DummyData.sampleGroupPurpose;
  String _selectedGroupLead = DummyData.sampleGroupLead;

  @override
  void initState() {
    super.initState();
    _groupNameController =
        TextEditingController(text: DummyData.sampleGroupName);
    _membersScrollController = ScrollController();
  }

  @override
  void dispose() {
    _groupNameController.dispose();
    _membersScrollController.dispose();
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
            title: DummyData.groupCheckinHeaderTitle,
            subtitle: DummyData.deskLocation,
            time: DummyData.groupCheckinTime,
            onBackPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
          ),

          // Main Content Area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Column: Group Details Form
                  SizedBox(
                    width: 350,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Group details',
                            style: TextStyle(
                              color: AppColors.textDark,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Group Name Input
                          _buildTextField(
                            label: 'Group name',
                            controller: _groupNameController,
                          ),
                          const SizedBox(height: 14),

                          // Office to visit
                          _buildDropdownField(
                            label: 'Office to visit',
                            value: _selectedOffice,
                            items: [
                              'Gulf Tech Solutions · Fl 7',
                              'Al Noor Legal · Fl 12',
                              'Doha Capital · Fl 15',
                            ],
                            onChanged: (val) {
                              if (val != null) {
                                setState(() => _selectedOffice = val);
                              }
                            },
                          ),
                          const SizedBox(height: 14),

                          // Host
                          _buildDropdownField(
                            label: 'Host',
                            value: _selectedHost,
                            items: ['Omar Farouk', 'Sara Haddad', 'Khalid Al-Sulaiti'],
                            onChanged: (val) {
                              if (val != null) {
                                setState(() => _selectedHost = val);
                              }
                            },
                          ),
                          const SizedBox(height: 14),

                          // Purpose
                          _buildDropdownField(
                            label: 'Purpose',
                            value: _selectedPurpose,
                            items: ['Training', 'Project meeting', 'Conference', 'Tour'],
                            onChanged: (val) {
                              if (val != null) {
                                setState(() => _selectedPurpose = val);
                              }
                            },
                          ),
                          const SizedBox(height: 14),

                          // Group lead
                          _buildDropdownField(
                            label: 'Group lead',
                            value: _selectedGroupLead,
                            items: ['Layla Hassan', 'Ali Rahman', 'Maya Joseph'],
                            onChanged: (val) {
                              if (val != null) {
                                setState(() => _selectedGroupLead = val);
                              }
                            },
                          ),

                          const Spacer(),

                          // Bottom Bulk Invite Notice Box
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFF1F5F9)),
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'From bulk invite',
                                  style: TextStyle(
                                    color: AppColors.textGrey,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  DummyData.bulkInviteNotice,
                                  style: TextStyle(
                                    color: AppColors.textDark,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  // Right Column: Members Progress & List
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header & Progress Indicator
                          _buildMembersProgressHeader(),

                          const SizedBox(height: 16),

                          // Members List
                          Expanded(
                            child: _buildMembersList(),
                          ),

                          const SizedBox(height: 16),

                          // Bottom Actions Row
                          _buildBottomActionBar(context),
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

  // ---------------------------------------------------------------------------
  // LEFT COLUMN FORM FIELDS
  // ---------------------------------------------------------------------------

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 46,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border),
          ),
          child: TextField(
            controller: controller,
            style: const TextStyle(
              color: AppColors.textDark,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            decoration: const InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              border: InputBorder.none,
              isDense: true,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: items.contains(value) ? value : items.first,
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.textGrey,
                size: 20,
              ),
              isExpanded: true,
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              onChanged: onChanged,
              items: items.map<DropdownMenuItem<String>>((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item, overflow: TextOverflow.ellipsis),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // RIGHT COLUMN MEMBERS WIDGETS
  // ---------------------------------------------------------------------------

  /// Header showing "5 of 8 ready" & teal progress bar
  Widget _buildMembersProgressHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Members',
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  DummyData.membersSubtitle,
                  style: TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const Text(
              DummyData.membersProgressText,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Progress Bar
        Stack(
          children: [
            Container(
              height: 6,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            FractionallySizedBox(
              widthFactor: 5 / 8,
              child: Container(
                height: 6,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// List of 8 group members with always visible thin scrollbar
  Widget _buildMembersList() {
    final members = DummyData.groupMembers;

    return Scrollbar(
      controller: _membersScrollController,
      thumbVisibility: true,
      thickness: 4,
      radius: const Radius.circular(2),
      child: ListView.separated(
        controller: _membersScrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(right: 12),
        itemCount: members.length,
        separatorBuilder: (context, index) => const Divider(
          color: Color(0xFFF1F5F9),
          height: 1,
        ),
        itemBuilder: (context, index) {
        final member = members[index];
        final isScanned = member.badgeNumber != null;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              // Initials Avatar
              CircleAvatar(
                radius: 18,
                backgroundColor: isScanned
                    ? AppColors.primaryLight
                    : const Color(0xFFF1F5F9),
                child: Text(
                  member.initials,
                  style: TextStyle(
                    color: isScanned ? AppColors.primary : AppColors.textGrey,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 14),

              // Name & Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      member.name,
                      style: const TextStyle(
                        color: AppColors.textDark,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      member.subtitle,
                      style: const TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              // Right Action / Status Badge
              if (isScanned) ...[
                const Icon(
                  Icons.check,
                  color: AppColors.primary,
                  size: 18,
                ),
                const SizedBox(width: 6),
                Text(
                  member.badgeNumber!,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ] else ...[
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(
                        color: AppColors.primary, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                  ),
                  child: const Text(
                    'Scan ID + card',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    ),
    );
  }

  /// Bottom action bar (+ Add walk-in member, Cancel, Punch in 5 members)
  Widget _buildBottomActionBar(BuildContext context) {
    return Row(
      children: [
        // Add walk-in member
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(
            Icons.add,
            color: AppColors.textDark,
            size: 18,
          ),
          label: const Text(
            DummyData.addWalkInMemberButtonText,
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            side: const BorderSide(color: AppColors.border, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          ),
        ),

        const Spacer(),

        // Cancel
        OutlinedButton(
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            side: const BorderSide(color: AppColors.border, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
          child: const Text(
            'Cancel',
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(width: 12),

        // Punch in 5 members (Formatted neatly without awkward wrapping/overlap)
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text(
            DummyData.punchInMembersButtonText,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
