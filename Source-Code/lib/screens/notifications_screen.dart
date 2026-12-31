import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _AppNotification {
  _AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.color,
    this.unread = true,
  });

  final String id;
  final String title;
  final String message;
  final String time;
  final IconData icon;
  final Color color;
  bool unread;
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _dailyReminders = true;
  bool _newQuestions = true;
  bool _learningUpdates = true;
  bool _achievements = true;

  final List<_AppNotification> _items = [
    _AppNotification(
      id: 'n1',
      title: 'Daily Practice Reminder',
      message: 'Keep your 5-day streak alive! Answer today\'s interview question.',
      time: '10m ago',
      icon: Icons.alarm_rounded,
      color: AppTheme.primaryPurple,
      unread: true,
    ),
    _AppNotification(
      id: 'n2',
      title: 'New Question Added',
      message: 'A new Technical question on SQL Joins & DBMS ACID properties is ready.',
      time: '2h ago',
      icon: Icons.help_outline_rounded,
      color: AppTheme.accentBlue,
      unread: true,
    ),
    _AppNotification(
      id: 'n3',
      title: 'Learning Update',
      message: 'New 7-Day Campus Placement Preparation Guide added to your library.',
      time: 'Yesterday',
      icon: Icons.menu_book_rounded,
      color: const Color(0xFF4F46E5),
      unread: false,
    ),
    _AppNotification(
      id: 'n4',
      title: 'Achievement Unlocked!',
      message: 'You earned the "5-Day Streak" badge. Keep practicing every day!',
      time: '2d ago',
      icon: Icons.emoji_events_rounded,
      color: const Color(0xFF1D4ED8),
      unread: false,
    ),
  ];

  void _markAllRead() {
    setState(() {
      for (final item in _items) {
        item.unread = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasUnread = _items.any((n) => n.unread);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (hasUnread)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Text(
            'Recent Alerts',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ..._items.map(
            (n) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                margin: EdgeInsets.zero,
                child: ListTile(
                  onTap: () => setState(() => n.unread = false),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: n.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(n.icon, size: 20, color: n.color),
                  ),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          n.title,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (n.unread)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppTheme.primaryPurple,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '${n.message}\n${n.time}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        height: 1.35,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Notification Settings',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Daily Practice Reminders'),
                  value: _dailyReminders,
                  onChanged: (v) => setState(() => _dailyReminders = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('New Questions'),
                  value: _newQuestions,
                  onChanged: (v) => setState(() => _newQuestions = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Learning Updates'),
                  value: _learningUpdates,
                  onChanged: (v) => setState(() => _learningUpdates = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Achievements'),
                  value: _achievements,
                  onChanged: (v) => setState(() => _achievements = v),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
