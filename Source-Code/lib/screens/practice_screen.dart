import 'package:material_ui/material_ui.dart';

import '../models/interview_question.dart';
import '../theme/app_theme.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({
    super.key,
    required this.questions,
    required this.selectedCategory,
    required this.onCategoryChanged,
    required this.practicedIds,
    required this.bookmarkedIds,
    required this.onTogglePracticed,
    required this.onToggleBookmark,
  });

  final List<InterviewQuestion> questions;
  final QuestionCategory? selectedCategory;
  final ValueChanged<QuestionCategory?> onCategoryChanged;
  final Set<String> practicedIds;
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onTogglePracticed;
  final ValueChanged<String> onToggleBookmark;

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  final Set<String> _expandedIds = {};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<InterviewQuestion> get _filteredQuestions {
    return widget.questions.where((q) {
      final matchesCategory =
          widget.selectedCategory == null || q.category == widget.selectedCategory;
      final trimmed = _query.trim().toLowerCase();
      final matchesQuery = trimmed.isEmpty ||
          q.title.toLowerCase().contains(trimmed) ||
          q.category.label.toLowerCase().contains(trimmed);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = _filteredQuestions;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Practice Bank',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Browse curated questions, review sample answers, and track mastery.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search interview questions...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                            icon: const Icon(Icons.close_rounded),
                          )
                        : null,
                    filled: true,
                    fillColor: theme.cardTheme.color,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('All'),
                    selected: widget.selectedCategory == null,
                    onSelected: (_) => widget.onCategoryChanged(null),
                  ),
                ),
                ...QuestionCategory.values.map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(category.label),
                      selected: widget.selectedCategory == category,
                      onSelected: (_) => widget.onCategoryChanged(category),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Text(
                      'No matching questions found.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final q = items[index];
                      final isPracticed = widget.practicedIds.contains(q.id);
                      final isBookmarked = widget.bookmarkedIds.contains(q.id);
                      final isExpanded = _expandedIds.contains(q.id);

                      return Card(
                        margin: EdgeInsets.zero,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  _Badge(
                                    label: q.category.label,
                                    color: AppTheme.primaryPurple,
                                  ),
                                  const SizedBox(width: 8),
                                  _Badge(
                                    label: q.difficulty.label,
                                    color: AppTheme.accentBlue,
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    visualDensity: VisualDensity.compact,
                                    onPressed: () => widget.onToggleBookmark(q.id),
                                    icon: Icon(
                                      isBookmarked
                                          ? Icons.bookmark_rounded
                                          : Icons.bookmark_outline_rounded,
                                      color: isBookmarked
                                          ? AppTheme.primaryPurple
                                          : theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                q.title,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  height: 1.3,
                                ),
                              ),
                              const SizedBox(height: 12),
                              if (isExpanded) ...[
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: theme.brightness == Brightness.dark
                                        ? const Color(0xFF1F2440)
                                        : AppTheme.softBlue,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Sample Answer',
                                        style: theme.textTheme.labelLarge?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: AppTheme.accentBlue,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        q.sampleAnswer,
                                        style: theme.textTheme.bodyMedium?.copyWith(
                                          height: 1.45,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      ...q.keyPoints.map(
                                        (point) => Padding(
                                          padding: const EdgeInsets.only(top: 4),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Icon(
                                                Icons.check_circle_rounded,
                                                size: 16,
                                                color: AppTheme.primaryPurple,
                                              ),
                                              const SizedBox(width: 6),
                                              Expanded(
                                                child: Text(
                                                  point,
                                                  style: theme.textTheme.bodySmall,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 12),
                              ],
                              Row(
                                children: [
                                  TextButton.icon(
                                    onPressed: () => setState(() {
                                      if (isExpanded) {
                                        _expandedIds.remove(q.id);
                                      } else {
                                        _expandedIds.add(q.id);
                                      }
                                    }),
                                    icon: Icon(
                                      isExpanded
                                          ? Icons.expand_less_rounded
                                          : Icons.lightbulb_outline_rounded,
                                      size: 18,
                                    ),
                                    label: Text(
                                      isExpanded ? 'Hide Answer' : 'View Answer',
                                    ),
                                  ),
                                  const Spacer(),
                                  FilledButton.tonalIcon(
                                    onPressed: () => widget.onTogglePracticed(q.id),
                                    icon: Icon(
                                      isPracticed
                                          ? Icons.check_circle_rounded
                                          : Icons.radio_button_unchecked_rounded,
                                      size: 18,
                                    ),
                                    label: Text(isPracticed ? 'Practiced' : 'Mark Done'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
