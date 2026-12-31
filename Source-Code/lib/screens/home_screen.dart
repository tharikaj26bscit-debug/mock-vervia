import 'package:material_ui/material_ui.dart';

import '../models/interview_question.dart';
import '../theme/app_theme.dart';
import 'learning_library_screen.dart';
import 'leaderboard_screen.dart';
import 'notifications_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.practicedCount,
    required this.totalQuestions,
    required this.bookmarkedCount,
    required this.completedMocks,
    required this.onStartMock,
    required this.onOpenCategory,
    required this.onOpenDailyQuestion,
  });

  final int practicedCount;
  final int totalQuestions;
  final int bookmarkedCount;
  final int completedMocks;
  final VoidCallback onStartMock;
  final ValueChanged<QuestionCategory> onOpenCategory;
  final VoidCallback onOpenDailyQuestion;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final progress = totalQuestions == 0 ? 0.0 : practicedCount / totalQuestions;
    final readinessPercent = (progress * 100).round();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          // Header
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: AppTheme.brandGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Vervia',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                      ),
                    ),
                    Text(
                      'Interview Prep Dashboard',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark ? Colors.white60 : AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF232844) : AppTheme.softPurple,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.local_fire_department_rounded,
                      size: 16,
                      color: isDark
                          ? const Color(0xFFA78BFA)
                          : AppTheme.primaryPurple,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '5d streak',
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppTheme.primaryPurple,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const NotificationsScreen(),
                  ),
                ),
                tooltip: 'Notifications',
                icon: const Icon(Icons.notifications_outlined),
              ),
            ],
          ),
          const SizedBox(height: 22),

          // 1. Daily Interview Practice Hero Card
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: AppTheme.brandGradient,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryPurple.withValues(alpha: 0.25),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'DAILY INTERVIEW PRACTICE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Ace your next\ninterview with clarity',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '$practicedCount of $totalQuestions core questions practiced ($readinessPercent% ready).',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.88),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: Colors.white.withValues(alpha: 0.24),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: onStartMock,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.primaryPurple,
                  ),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Start Mock Interview'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Daily Interview Question shortcut
          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              onTap: onOpenDailyQuestion,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF231E45) : AppTheme.softPurple,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.today_rounded,
                  color: AppTheme.primaryPurple,
                  size: 22,
                ),
              ),
              title: const Text(
                'Question of the Day',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'One new question, explanation & sample answer daily',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
            ),
          ),
          const SizedBox(height: 10),
          // Learning Library shortcut
          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LearningLibraryScreen(),
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1A2542) : AppTheme.softBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: AppTheme.accentBlue,
                  size: 22,
                ),
              ),
              title: const Text(
                'Learning Library',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'Interview tips, notes, tutorials & prep guides',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
            ),
          ),
          const SizedBox(height: 10),
          // Student Leaderboard shortcut
          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LeaderboardScreen(),
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1F223D) : const Color(0xFFEEF0FB),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.leaderboard_rounded,
                  color: AppTheme.deepPurple,
                  size: 22,
                ),
              ),
              title: const Text(
                'Student Leaderboard',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text(
                'Rankings by practice, quizzes & achievements',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
            ),
          ),
          const SizedBox(height: 20),

          // 2. Learning Progress
          Text(
            'Learning Progress',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.check_circle_outline_rounded,
                  label: 'Practiced',
                  value: '$practicedCount',
                  tint: AppTheme.accentBlue,
                  bgTint:
                      isDark ? const Color(0xFF1A2542) : AppTheme.softBlue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  icon: Icons.bookmark_outline_rounded,
                  label: 'Saved',
                  value: '$bookmarkedCount',
                  tint: AppTheme.primaryPurple,
                  bgTint:
                      isDark ? const Color(0xFF231E45) : AppTheme.softPurple,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  icon: Icons.mic_none_rounded,
                  label: 'Mocks',
                  value: '$completedMocks',
                  tint: AppTheme.deepPurple,
                  bgTint: isDark
                      ? const Color(0xFF1F223D)
                      : const Color(0xFFEEF0FB),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // 3. Recommended Topics
          Text(
            'Recommended Topics',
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
            childAspectRatio: 1.32,
            children: [
              _CategoryCard(
                category: QuestionCategory.hr,
                subtitle: 'Behavioral & fit',
                icon: Icons.workspace_premium_outlined,
                color: AppTheme.primaryPurple,
                onTap: () => onOpenCategory(QuestionCategory.hr),
              ),
              _CategoryCard(
                category: QuestionCategory.technical,
                subtitle: 'Core CS concepts',
                icon: Icons.memory_rounded,
                color: AppTheme.accentBlue,
                onTap: () => onOpenCategory(QuestionCategory.technical),
              ),
              _CategoryCard(
                category: QuestionCategory.coding,
                subtitle: 'DSA & algorithms',
                icon: Icons.code_rounded,
                color: const Color(0xFF4F46E5),
                onTap: () => onOpenCategory(QuestionCategory.coding),
              ),
              _CategoryCard(
                category: QuestionCategory.groupDiscussion,
                subtitle: 'Team debates',
                icon: Icons.groups_outlined,
                color: const Color(0xFF1D4ED8),
                onTap: () => onOpenCategory(QuestionCategory.groupDiscussion),
              ),
              _CategoryCard(
                category: QuestionCategory.communication,
                subtitle: 'Clarity & speaking',
                icon: Icons.record_voice_over_outlined,
                color: AppTheme.deepPurple,
                onTap: () => onOpenCategory(QuestionCategory.communication),
              ),
              _CategoryCard(
                category: QuestionCategory.aptitude,
                subtitle: 'Logic & quant',
                icon: Icons.calculate_outlined,
                color: const Color(0xFF0284C7),
                onTap: () => onOpenCategory(QuestionCategory.aptitude),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // 4. Achievements
          Text(
            'Achievements',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 108,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _AchievementCard(
                  icon: Icons.star_rounded,
                  title: 'First Step',
                  subtitle: 'Started prep',
                  unlocked: practicedCount > 0,
                  color: AppTheme.primaryPurple,
                ),
                const SizedBox(width: 12),
                _AchievementCard(
                  icon: Icons.local_fire_department_rounded,
                  title: '5-Day Streak',
                  subtitle: 'Consistent',
                  unlocked: true,
                  color: AppTheme.accentBlue,
                ),
                const SizedBox(width: 12),
                _AchievementCard(
                  icon: Icons.mic_rounded,
                  title: 'Mock Ready',
                  subtitle: 'Finish 1 mock',
                  unlocked: completedMocks > 0,
                  color: const Color(0xFF4F46E5),
                ),
                const SizedBox(width: 12),
                _AchievementCard(
                  icon: Icons.bookmark_added_rounded,
                  title: 'Smart Saver',
                  subtitle: 'Save 1+ topic',
                  unlocked: bookmarkedCount > 0,
                  color: const Color(0xFF1D4ED8),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // 5. Recent Activities
          Text(
            'Recent Activities',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                _ActivityTile(
                  icon: Icons.check_circle_rounded,
                  color: AppTheme.accentBlue,
                  title: 'Practiced a Technical question',
                  subtitle: 'Sync vs. asynchronous execution',
                  time: 'Today',
                ),
                const Divider(height: 1, indent: 56),
                _ActivityTile(
                  icon: Icons.bookmark_rounded,
                  color: AppTheme.primaryPurple,
                  title: 'Saved a Behavioral question',
                  subtitle: 'Resolving team conflict (STAR)',
                  time: 'Yesterday',
                ),
                const Divider(height: 1, indent: 56),
                _ActivityTile(
                  icon: Icons.person_rounded,
                  color: const Color(0xFF4F46E5),
                  title: 'Updated Student Profile',
                  subtitle: 'Added skills and career goals',
                  time: '2d ago',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.tint,
    required this.bgTint,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color tint;
  final Color bgTint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: bgTint,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: tint),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final QuestionCategory category;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.label,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AchievementCard extends StatelessWidget {
  const _AchievementCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.unlocked,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool unlocked;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveColor =
        unlocked ? color : theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.45);

    return SizedBox(
      width: 126,
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: effectiveColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: effectiveColor),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                subtitle,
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
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String time;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 18, color: color),
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: Text(
        time,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontSize: 11,
        ),
      ),
    );
  }
}
