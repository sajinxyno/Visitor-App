import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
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
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isSmall = constraints.maxWidth < 950;
                final leftWidth = isSmall ? 290.0 : 350.0;
                final gap = isSmall ? AppSpacing.medium : AppSpacing.large;

                return Padding(
                  padding: EdgeInsets.all(isSmall ? AppSpacing.medium : AppSpacing.large),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Column: Group Details Form
                      SizedBox(
                        width: leftWidth,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: AppRadius.largeRadius,
                            border: Border.all(color: AppColors.border),
                          ),
                          padding: EdgeInsets.all(isSmall ? AppSpacing.medium : AppSpacing.large),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Group details',
                                  style: AppTextStyles.headerTitle,
                                ),
                                const SizedBox(height: AppSpacing.regular),

                                // Group Name Input
                                _buildTextField(
                                  label: 'Group name',
                                  controller: _groupNameController,
                                ),
                                const SizedBox(height: AppSpacing.mediumLarge),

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
                                const SizedBox(height: AppSpacing.mediumLarge),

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
                                const SizedBox(height: AppSpacing.mediumLarge),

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
                                const SizedBox(height: AppSpacing.mediumLarge),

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

                                const SizedBox(height: AppSpacing.large),

                                // Bottom Bulk Invite Notice Box
                                Container(
                                  padding: const EdgeInsets.all(AppSpacing.mediumLarge),
                                  decoration: BoxDecoration(
                                    color: AppColors.surfaceSubtle,
                                    borderRadius: AppRadius.regularRadius,
                                    border: Border.all(color: AppColors.neutralLight),
                                  ),
                                  child: const Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'From bulk invite',
                                        style: AppTextStyles.smallCaption,
                                      ),
                                      SizedBox(height: AppSpacing.xs),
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
                      ),

                      SizedBox(width: gap),

                      // Right Column: Members Progress & List
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: AppRadius.largeRadius,
                            border: Border.all(color: AppColors.border),
                          ),
                          padding: const EdgeInsets.all(AppSpacing.extraLarge),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Header & Progress Indicator
                              _buildMembersProgressHeader(),

                              const SizedBox(height: AppSpacing.regular),

                              // Members List
                              Expanded(
                                child: _buildMembersList(),
                              ),

                              const SizedBox(height: AppSpacing.regular),

                              // Bottom Actions Row
                              _buildBottomActionBar(context),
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
          style: AppTextStyles.body,
        ),
        const SizedBox(height: AppSpacing.xxs),
        Container(
          height: 46,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: AppRadius.mediumRadius,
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
                  EdgeInsets.symmetric(horizontal: AppSpacing.mediumLarge, vertical: AppSpacing.medium),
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
          style: AppTextStyles.body,
        ),
        const SizedBox(height: AppSpacing.xxs),
        Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.mediumLarge),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: AppRadius.mediumRadius,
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
                  style: AppTextStyles.sectionTitle,
                ),
                SizedBox(height: 2),
                Text(
                  DummyData.membersSubtitle,
                  style: AppTextStyles.subtitle,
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
        const SizedBox(height: AppSpacing.mediumLarge),

        // Progress Bar
        Stack(
          children: [
            Container(
              height: AppSpacing.xxs,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            FractionallySizedBox(
              widthFactor: 5 / 8,
              child: Container(
                height: AppSpacing.xxs,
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
        padding: const EdgeInsets.only(right: AppSpacing.medium),
        itemCount: members.length,
        separatorBuilder: (context, index) => const Divider(
          color: AppColors.neutralLight,
          height: 1,
        ),
        itemBuilder: (context, index) {
        final member = members[index];
        final isScanned = member.badgeNumber != null;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.medium),
          child: Row(
            children: [
              // Initials Avatar
              CircleAvatar(
                radius: 18,
                backgroundColor: isScanned
                    ? AppColors.primaryLight
                    : AppColors.neutralLight,
                child: Text(
                  member.initials,
                  style: TextStyle(
                    color: isScanned ? AppColors.primary : AppColors.textGrey,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.mediumLarge),

              // Name & Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      member.name,
                      style: AppTextStyles.cardTitle,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      member.subtitle,
                      style: AppTextStyles.caption,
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
                const SizedBox(width: AppSpacing.xxs),
                Text(
                  member.badgeNumber!,
                  style: AppTextStyles.link,
                ),
              ] else ...[
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(
                        color: AppColors.primary, width: 1.5),
                    shape: const RoundedRectangleBorder(
                      borderRadius: AppRadius.smallRadius,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.mediumLarge,
                      vertical: AppSpacing.semiMedium,
                    ),
                  ),
                  child: const Text(
                    'Scan ID + card',
                    style: AppTextStyles.link,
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
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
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
              style: AppTextStyles.secondaryButton,
            ),
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              side: const BorderSide(color: AppColors.border, width: 1.5),
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadius.mediumRadius,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: AppSpacing.medium,
              ),
            ),
          ),

          const SizedBox(width: AppSpacing.medium),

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
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadius.mediumRadius,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.large,
                vertical: AppSpacing.medium,
              ),
            ),
            child: const Text(
              'Cancel',
              style: AppTextStyles.secondaryButton,
            ),
          ),

          const SizedBox(width: AppSpacing.medium),

          // Punch in 5 members
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.large,
                vertical: AppSpacing.medium,
              ),
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadius.mediumRadius,
              ),
            ),
            child: const Text(
              DummyData.punchInMembersButtonText,
              style: AppTextStyles.primaryButton,
            ),
          ),
        ],
      ),
    );
  }
}
