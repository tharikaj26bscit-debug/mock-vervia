import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.onLogout,
  });

  final VoidCallback onLogout;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _language = 'English';
  bool _largeText = false;
  bool _highContrast = false;
  bool _showOnLeaderboard = true;
  bool _saveHistory = true;

  static const List<String> _languages = ['English', 'Tamil', 'Hindi'];

  void _showHelpDialog() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Help & Support'),
        content: const Text(
          'Vervia Interview Prep Studio\n\n'
          '• Need help with mock interviews or coding practice? Review the Learning Library guides.\n'
          '• For feedback or support, reach out to support@vervia.app.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _confirmLogout() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to log out of Vervia?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              Navigator.of(context).pop();
              widget.onLogout();
            },
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          _SectionTitle('Profile Management'),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.person_outline_rounded,
                    color: AppTheme.primaryPurple,
                  ),
                  title: const Text('Manage Profile'),
                  subtitle: const Text('Name, education, skills & goals'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).pop(),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(
                    Icons.language_rounded,
                    color: AppTheme.accentBlue,
                  ),
                  title: const Text('Language'),
                  subtitle: Text(_language),
                  trailing: DropdownButton<String>(
                    value: _language,
                    underline: const SizedBox.shrink(),
                    items: _languages
                        .map(
                          (lang) => DropdownMenuItem(
                            value: lang,
                            child: Text(lang),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => _language = value);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          _SectionTitle('Accessibility'),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(
                    Icons.text_fields_rounded,
                    color: AppTheme.primaryPurple,
                  ),
                  title: const Text('Larger Text'),
                  subtitle: const Text('Increase reading comfort'),
                  value: _largeText,
                  onChanged: (v) => setState(() => _largeText = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(
                    Icons.contrast_rounded,
                    color: AppTheme.accentBlue,
                  ),
                  title: const Text('High Contrast'),
                  subtitle: const Text('Boost visual clarity'),
                  value: _highContrast,
                  onChanged: (v) => setState(() => _highContrast = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          _SectionTitle('Privacy'),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(
                    Icons.leaderboard_outlined,
                    color: AppTheme.primaryPurple,
                  ),
                  title: const Text('Show on Leaderboard'),
                  subtitle: const Text('Allow peers to see your rank'),
                  value: _showOnLeaderboard,
                  onChanged: (v) => setState(() => _showOnLeaderboard = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(
                    Icons.history_rounded,
                    color: AppTheme.accentBlue,
                  ),
                  title: const Text('Save Practice History'),
                  subtitle: const Text('Keep scores and session logs'),
                  value: _saveHistory,
                  onChanged: (v) => setState(() => _saveHistory = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          _SectionTitle('Support'),
          Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: const Icon(
                Icons.help_outline_rounded,
                color: AppTheme.primaryPurple,
              ),
              title: const Text('Help & Support'),
              subtitle: const Text('FAQs, tips & contact details'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: _showHelpDialog,
            ),
          ),
          const SizedBox(height: 22),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _confirmLogout,
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFDC2626),
                side: const BorderSide(color: Color(0xFFEF4444)),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.logout_rounded),
              label: Text(
                'Log Out',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: const Color(0xFFDC2626),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
