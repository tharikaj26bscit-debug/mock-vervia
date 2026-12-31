import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'resume_analyzer_screen.dart';

class ResumeBuilderScreen extends StatefulWidget {
  const ResumeBuilderScreen({super.key});

  @override
  State<ResumeBuilderScreen> createState() => _ResumeBuilderScreenState();
}

class _ResumeBuilderScreenState extends State<ResumeBuilderScreen> {
  bool _showPreview = false;

  // Personal Details
  final _nameCtrl = TextEditingController(text: 'Aarav Sharma');
  final _emailCtrl = TextEditingController(text: 'aarav.sharma@email.com');
  final _phoneCtrl = TextEditingController(text: '+91 98765 43210');
  final _linkCtrl = TextEditingController(text: 'github.com/aaravsharma');

  // Education
  final _degreeCtrl =
      TextEditingController(text: 'B.Sc. Information Technology');
  final _collegeCtrl =
      TextEditingController(text: 'KPR College of Arts Science and Research');
  final _yearCtrl = TextEditingController(text: '2023 – 2026 | CGPA: 8.7');

  // Skills, Projects & Achievements
  final _skillsCtrl =
      TextEditingController(text: 'Flutter, Dart, Python, Java, SQL, Git');
  final _projectsCtrl = TextEditingController(
    text:
        'Vervia Interview Prep App — Built a mobile app with AI mock interviews, coding editor, and aptitude quizzes.\n'
        'Campus Event Tracker — Created a responsive web dashboard for student registrations.',
  );
  final _achievementsCtrl = TextEditingController(
    text:
        'Finalist, Inter-College App Development Hackathon 2026\n'
        'Completed SQL & Python Foundations Certification',
  );

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _linkCtrl.dispose();
    _degreeCtrl.dispose();
    _collegeCtrl.dispose();
    _yearCtrl.dispose();
    _skillsCtrl.dispose();
    _projectsCtrl.dispose();
    _achievementsCtrl.dispose();
    super.dispose();
  }

  List<String> _splitLines(String text) => text
      .split('\n')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();

  List<String> _splitSkills(String text) => text
      .split(',')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Builder'),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ResumeAnalyzerScreen(),
              ),
            ),
            icon: const Icon(Icons.auto_awesome_rounded, size: 18),
            label: const Text('Analyze'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Edit / Preview toggle
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1D2240) : AppTheme.softPurple,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _ToggleTab(
                      label: 'Edit Details',
                      selected: !_showPreview,
                      onTap: () => setState(() => _showPreview = false),
                    ),
                  ),
                  Expanded(
                    child: _ToggleTab(
                      label: 'Preview Resume',
                      selected: _showPreview,
                      onTap: () => setState(() => _showPreview = true),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: _showPreview ? _buildPreview(context) : _buildForm(context),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      children: [
        _SectionCard(
          title: 'Personal Details',
          icon: Icons.person_outline_rounded,
          children: [
            _field(_nameCtrl, 'Full Name'),
            const SizedBox(height: 12),
            _field(_emailCtrl, 'Email', keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 12),
            _field(_phoneCtrl, 'Phone', keyboardType: TextInputType.phone),
            const SizedBox(height: 12),
            _field(_linkCtrl, 'LinkedIn / GitHub / Portfolio'),
          ],
        ),
        const SizedBox(height: 14),
        _SectionCard(
          title: 'Education',
          icon: Icons.school_outlined,
          children: [
            _field(_degreeCtrl, 'Degree / Program'),
            const SizedBox(height: 12),
            _field(_collegeCtrl, 'College / University'),
            const SizedBox(height: 12),
            _field(_yearCtrl, 'Year & CGPA'),
          ],
        ),
        const SizedBox(height: 14),
        _SectionCard(
          title: 'Skills',
          icon: Icons.code_rounded,
          children: [
            _field(
              _skillsCtrl,
              'Skills (comma separated)',
              maxLines: 2,
            ),
          ],
        ),
        const SizedBox(height: 14),
        _SectionCard(
          title: 'Projects',
          icon: Icons.folder_outlined,
          children: [
            _field(
              _projectsCtrl,
              'One project per line',
              maxLines: 4,
            ),
          ],
        ),
        const SizedBox(height: 14),
        _SectionCard(
          title: 'Achievements',
          icon: Icons.emoji_events_outlined,
          children: [
            _field(
              _achievementsCtrl,
              'One achievement per line',
              maxLines: 3,
            ),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () => setState(() => _showPreview = true),
            icon: const Icon(Icons.visibility_rounded),
            label: const Text('Preview Resume'),
          ),
        ),
      ],
    );
  }

  Widget _buildPreview(BuildContext context) {
    final skills = _splitSkills(_skillsCtrl.text);
    final projects = _splitLines(_projectsCtrl.text);
    final achievements = _splitLines(_achievementsCtrl.text);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      children: [
        Card(
          margin: EdgeInsets.zero,
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: DefaultTextStyle(
              style: const TextStyle(color: AppTheme.textPrimary, fontSize: 13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _nameCtrl.text.trim().isEmpty
                        ? 'Your Name'
                        : _nameCtrl.text.trim(),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.primaryPurple,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${_emailCtrl.text.trim()}  •  ${_phoneCtrl.text.trim()}',
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  if (_linkCtrl.text.trim().isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      _linkCtrl.text.trim(),
                      style: const TextStyle(
                        color: AppTheme.accentBlue,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const Divider(height: 24),
                  const _PreviewHeading('EDUCATION'),
                  Text(
                    _degreeCtrl.text.trim(),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text(_collegeCtrl.text.trim()),
                  Text(
                    _yearCtrl.text.trim(),
                    style: const TextStyle(color: AppTheme.textSecondary),
                  ),
                  if (skills.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    const _PreviewHeading('SKILLS'),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: skills
                          .map(
                            (skill) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.softPurple,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                skill,
                                style: const TextStyle(
                                  color: AppTheme.primaryPurple,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                  if (projects.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    const _PreviewHeading('PROJECTS'),
                    ...projects.map(
                      (p) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text('•  $p', style: const TextStyle(height: 1.4)),
                      ),
                    ),
                  ],
                  if (achievements.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    const _PreviewHeading('ACHIEVEMENTS'),
                    ...achievements.map(
                      (a) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text('•  $a', style: const TextStyle(height: 1.4)),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => setState(() => _showPreview = false),
            icon: const Icon(Icons.edit_rounded, size: 18),
            label: const Text('Back to Edit'),
          ),
        ),
      ],
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        alignLabelWithHint: maxLines > 1,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: AppTheme.primaryPurple),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _PreviewHeading extends StatelessWidget {
  const _PreviewHeading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          color: AppTheme.accentBlue,
          fontSize: 12,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.9,
        ),
      ),
    );
  }
}

class _ToggleTab extends StatelessWidget {
  const _ToggleTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? (isDark ? AppTheme.primaryPurple : Colors.white)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: selected
                ? (isDark ? Colors.white : AppTheme.primaryPurple)
                : (isDark ? Colors.white60 : AppTheme.textSecondary),
          ),
        ),
      ),
    );
  }
}
