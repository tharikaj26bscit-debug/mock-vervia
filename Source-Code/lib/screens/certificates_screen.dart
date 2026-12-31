import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _BadgeItem {
  const _BadgeItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.unlocked,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool unlocked;
}

class _CertificateItem {
  const _CertificateItem({
    required this.title,
    required this.category,
    required this.date,
    required this.id,
  });

  final String title;
  final String category;
  final String date;
  final String id;
}

const List<_BadgeItem> _badges = [
  _BadgeItem(
    title: 'First Mock',
    subtitle: 'Complete 1 AI mock',
    icon: Icons.mic_rounded,
    color: AppTheme.primaryPurple,
    unlocked: true,
  ),
  _BadgeItem(
    title: 'Code Solver',
    subtitle: 'Finish 3 coding tasks',
    icon: Icons.code_rounded,
    color: AppTheme.accentBlue,
    unlocked: true,
  ),
  _BadgeItem(
    title: '5-Day Streak',
    subtitle: 'Daily practice habit',
    icon: Icons.local_fire_department_rounded,
    color: Color(0xFF4F46E5),
    unlocked: true,
  ),
  _BadgeItem(
    title: 'Aptitude Ace',
    subtitle: 'Score 80%+ on quiz',
    icon: Icons.calculate_rounded,
    color: Color(0xFF0284C7),
    unlocked: true,
  ),
  _BadgeItem(
    title: 'GD Speaker',
    subtitle: 'Practice 3 GD topics',
    icon: Icons.groups_rounded,
    color: AppTheme.deepPurple,
    unlocked: false,
  ),
  _BadgeItem(
    title: 'Top Learner',
    subtitle: 'Read 5 library guides',
    icon: Icons.menu_book_rounded,
    color: Color(0xFF1D4ED8),
    unlocked: false,
  ),
];

const List<_CertificateItem> _certificates = [
  _CertificateItem(
    title: 'AI Mock Interview Mastery',
    category: 'Mock Interviews',
    date: 'Dec 2026',
    id: 'VRV-MOCK-2026-01',
  ),
  _CertificateItem(
    title: 'Coding Foundations Challenge',
    category: 'Coding Challenges',
    date: 'Dec 2026',
    id: 'VRV-CODE-2026-04',
  ),
  _CertificateItem(
    title: 'Interview Readiness Milestone',
    category: 'Learning Milestones',
    date: 'Dec 2026',
    id: 'VRV-LRN-2026-12',
  ),
];

class CertificatesScreen extends StatelessWidget {
  const CertificatesScreen({super.key});

  void _showCertificatePreview(BuildContext context, _CertificateItem cert) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color(0xFFFFFFFF), Color(0xFFF3F1FF), Color(0xFFEAF2FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(
              color: AppTheme.primaryPurple.withValues(alpha: 0.35),
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  gradient: AppTheme.brandGradient,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.workspace_premium_rounded,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'VERVIA CERTIFICATE',
                style: TextStyle(
                  color: AppTheme.accentBlue,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Aarav Sharma',
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'has successfully completed',
                style: TextStyle(color: AppTheme.textSecondary, fontSize: 12.5),
              ),
              const SizedBox(height: 6),
              Text(
                cert.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.primaryPurple,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Issued: ${cert.date}  ·  ID: ${cert.id}',
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unlockedCount = _badges.where((b) => b.unlocked).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Badges & Certificates'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppTheme.brandGradient,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.workspace_premium_rounded,
                  color: Colors.white,
                  size: 38,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your Achievements',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '$unlockedCount/${_badges.length} badges earned · ${_certificates.length} certificates',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          Text(
            'Earned Badges',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.38,
            children: _badges.map((badge) {
              final effectiveColor = badge.unlocked
                  ? badge.color
                  : theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.45);
              return Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: effectiveColor.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              badge.icon,
                              size: 20,
                              color: effectiveColor,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            badge.unlocked
                                ? Icons.verified_rounded
                                : Icons.lock_outline_rounded,
                            size: 16,
                            color: effectiveColor,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        badge.title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        badge.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),

          Text(
            'Certificates',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          ..._certificates.map(
            (cert) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                margin: EdgeInsets.zero,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.softPurple,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.workspace_premium_outlined,
                      color: AppTheme.primaryPurple,
                    ),
                  ),
                  title: Text(
                    cert.title,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    '${cert.category} · ${cert.date}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  trailing: FilledButton.tonal(
                    onPressed: () => _showCertificatePreview(context, cert),
                    child: const Text('View'),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
