import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'certificates_screen.dart';
import 'resume_builder_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.onLogout,
  });

  final VoidCallback onLogout;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _name = 'Aarav Sharma';
  String _education = 'B.Sc. Information Technology';
  String _college = 'KPR College of Arts Science and Research';
  String _careerGoals =
      'Become a full-stack mobile developer building clean, accessible apps that help students learn effectively.';
  final List<String> _skills = ['Flutter', 'Dart', 'Python', 'SQL', 'Git'];
  final List<String> _interests = [
    'Mobile Apps',
    'UI/UX Design',
    'System Design',
    'AI Tools',
  ];

  String get _initials {
    final parts = _name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'V';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  void _editProfile() {
    final nameCtrl = TextEditingController(text: _name);
    final eduCtrl = TextEditingController(text: _education);
    final collegeCtrl = TextEditingController(text: _college);
    final goalsCtrl = TextEditingController(text: _careerGoals);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            24,
            8,
            24,
            MediaQuery.of(sheetContext).viewInsets.bottom + 28,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit Student Profile',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText: 'Name',
                  prefixIcon: const Icon(Icons.person_outline_rounded),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: eduCtrl,
                decoration: InputDecoration(
                  labelText: 'Education',
                  prefixIcon: const Icon(Icons.school_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: collegeCtrl,
                decoration: InputDecoration(
                  labelText: 'College',
                  prefixIcon: const Icon(Icons.account_balance_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: goalsCtrl,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Career Goals',
                  alignLabelWithHint: true,
                  prefixIcon: const Icon(Icons.flag_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    setState(() {
                      if (nameCtrl.text.trim().isNotEmpty) {
                        _name = nameCtrl.text.trim();
                      }
                      _education = eduCtrl.text.trim();
                      _college = collegeCtrl.text.trim();
                      _careerGoals = goalsCtrl.text.trim();
                    });
                    Navigator.of(sheetContext).pop();
                  },
                  child: const Text('Save Changes'),
                ),
              ),
            ],
          ),
        );
      },
    ).whenComplete(() {
      nameCtrl.dispose();
      eduCtrl.dispose();
      collegeCtrl.dispose();
      goalsCtrl.dispose();
    });
  }

  Future<void> _addTag({
    required String title,
    required String hint,
    required List<String> target,
  }) async {
    final controller = TextEditingController();
    final added = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(controller.text.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (added != null && added.isNotEmpty && !target.contains(added)) {
      setState(() => target.add(added));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Student Profile',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
              ),
              IconButton(
                onPressed: _editProfile,
                tooltip: 'Edit Profile',
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SettingsScreen(onLogout: widget.onLogout),
                  ),
                ),
                tooltip: 'Settings',
                icon: const Icon(Icons.settings_outlined),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Profile hero header
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: AppTheme.brandGradient,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryPurple.withValues(alpha: 0.22),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 68,
                  height: 68,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.6),
                      width: 2,
                    ),
                  ),
                  child: Text(
                    _initials,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _education,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _college,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Education & College details card
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Academic Details',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _InfoRow(
                    icon: Icons.school_outlined,
                    label: 'Education',
                    value: _education,
                    color: AppTheme.primaryPurple,
                  ),
                  const Divider(height: 22),
                  _InfoRow(
                    icon: Icons.account_balance_outlined,
                    label: 'College',
                    value: _college,
                    color: AppTheme.accentBlue,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Skills section
          _TagSectionCard(
            title: 'Skills',
            tags: _skills,
            chipColor: isDark ? const Color(0xFF282356) : AppTheme.softPurple,
            textColor: isDark ? Colors.white : AppTheme.primaryPurple,
            onAdd: () => _addTag(
              title: 'Add Skill',
              hint: 'e.g., Java, React, Communication',
              target: _skills,
            ),
            onRemove: (skill) => setState(() => _skills.remove(skill)),
          ),
          const SizedBox(height: 16),
          // Interests section
          _TagSectionCard(
            title: 'Interests',
            tags: _interests,
            chipColor: isDark ? const Color(0xFF1A2847) : AppTheme.softBlue,
            textColor: isDark ? Colors.white : AppTheme.accentBlue,
            onAdd: () => _addTag(
              title: 'Add Interest',
              hint: 'e.g., Cloud Computing, Data Science',
              target: _interests,
            ),
            onRemove: (interest) =>
                setState(() => _interests.remove(interest)),
          ),
          const SizedBox(height: 16),
          // Career Goals section
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF231E45)
                              : AppTheme.softPurple,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.flag_rounded,
                          size: 18,
                          color: AppTheme.primaryPurple,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Career Goals',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _careerGoals,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      height: 1.5,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ResumeBuilderScreen(),
                ),
              ),
              icon: const Icon(Icons.description_outlined, size: 18),
              label: const Text('Build Resume'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonalIcon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const CertificatesScreen(),
                ),
              ),
              icon: const Icon(Icons.workspace_premium_outlined, size: 18),
              label: const Text('Badges & Certificates'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _editProfile,
              icon: const Icon(Icons.edit_rounded, size: 18),
              label: const Text('Edit Profile'),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TagSectionCard extends StatelessWidget {
  const _TagSectionCard({
    required this.title,
    required this.tags,
    required this.chipColor,
    required this.textColor,
    required this.onAdd,
    required this.onRemove,
  });

  final String title;
  final List<String> tags;
  final Color chipColor;
  final Color textColor;
  final VoidCallback onAdd;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tags
                  .map(
                    (tag) => Chip(
                      label: Text(
                        tag,
                        style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      backgroundColor: chipColor,
                      side: BorderSide.none,
                      deleteIcon: Icon(
                        Icons.close_rounded,
                        size: 16,
                        color: textColor.withValues(alpha: 0.7),
                      ),
                      onDeleted: () => onRemove(tag),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
