import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _ResumeReport {
  const _ResumeReport({
    required this.score,
    required this.verdict,
    required this.strengths,
    required this.suggestions,
  });

  final int score;
  final String verdict;
  final List<String> strengths;
  final List<String> suggestions;
}

class ResumeAnalyzerScreen extends StatefulWidget {
  const ResumeAnalyzerScreen({super.key});

  @override
  State<ResumeAnalyzerScreen> createState() => _ResumeAnalyzerScreenState();
}

class _ResumeAnalyzerScreenState extends State<ResumeAnalyzerScreen> {
  final TextEditingController _textController = TextEditingController();
  String? _uploadedFileName;
  _ResumeReport? _report;

  static const String _sampleResumeText =
      'Aarav Sharma | aarav.sharma@email.com | +91 98765 43210 | github.com/aaravsharma\n'
      'Education: B.Sc. Information Technology, KPR College (2023-2026), CGPA 8.7\n'
      'Skills: Flutter, Dart, Python, Java, SQL, Git\n'
      'Projects: Built Vervia Interview Prep App with AI mock interviews and coding practice. Improved study consistency by 30%.\n'
      'Achievements: Finalist at Inter-College Hackathon 2026.';

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _uploadSampleResume() {
    setState(() {
      _uploadedFileName = 'Aarav_Sharma_Resume.pdf';
      _textController.text = _sampleResumeText;
      _report = null;
    });
  }

  void _analyzeResume() {
    final raw = _textController.text.trim();
    if (raw.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Upload a resume or paste your resume text first.'),
        ),
      );
      return;
    }

    final lower = raw.toLowerCase();
    final words = raw.split(RegExp(r'\s+')).length;
    final strengths = <String>[];
    final suggestions = <String>[];
    int score = 35;

    if (lower.contains('@')) {
      score += 10;
      strengths.add('Contact email is present and easy to spot.');
    } else {
      suggestions.add('Add a professional email address at the top.');
    }

    if (lower.contains('education') || lower.contains('b.sc') || lower.contains('b.e')) {
      score += 10;
      strengths.add('Education section is clearly included.');
    } else {
      suggestions.add('Include an Education section with degree and year.');
    }

    if (lower.contains('skill')) {
      score += 12;
      strengths.add('Dedicated Skills section helps ATS keyword matching.');
    } else {
      suggestions.add('Add a Skills section listing languages and tools.');
    }

    if (lower.contains('project')) {
      score += 13;
      strengths.add('Projects highlight practical hands-on experience.');
    } else {
      suggestions.add('Add 1–2 relevant projects with your role and tools used.');
    }

    final hasMetrics = RegExp(r'\d+%|\d+\+').hasMatch(raw);
    if (hasMetrics) {
      score += 10;
      strengths.add('Includes measurable metrics to prove impact.');
    } else {
      suggestions.add(
        'Add numbers or percentages (e.g., "improved speed by 25%") to quantify impact.',
      );
    }

    final actionVerbs = ['built', 'developed', 'created', 'led', 'improved', 'designed'];
    if (actionVerbs.any((verb) => lower.contains(verb))) {
      score += 5;
      strengths.add('Uses strong action verbs to describe work.');
    } else {
      suggestions.add(
        'Start bullet points with action verbs like Built, Developed, or Improved.',
      );
    }

    if (words >= 40) {
      score += 5;
    } else {
      suggestions.add('Expand project descriptions with more concise detail.');
    }

    score = score.clamp(25, 98);
    final verdict = score >= 80
        ? 'Great resume! Strong ATS structure and clarity.'
        : score >= 60
            ? 'Good foundation — a few tweaks will make it stand out.'
            : 'Needs improvement — add missing sections and measurable results.';

    setState(() {
      _report = _ResumeReport(
        score: score,
        verdict: verdict,
        strengths: strengths,
        suggestions: suggestions,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final report = _report;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Resume Analyzer'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          // Upload Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppTheme.brandGradient,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.upload_file_rounded,
                        color: Colors.white, size: 24),
                    SizedBox(width: 8),
                    Text(
                      'Upload Your Resume',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Upload a PDF/DOCX or paste resume text below for an instant AI review.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.88),
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: _uploadSampleResume,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.primaryPurple,
                  ),
                  icon: const Icon(Icons.file_upload_outlined),
                  label: Text(
                    _uploadedFileName == null
                        ? 'Upload Resume'
                        : 'Replace Resume',
                  ),
                ),
                if (_uploadedFileName != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.description_rounded,
                            color: Colors.white, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          _uploadedFileName!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Resume text input
          TextField(
            controller: _textController,
            maxLines: 6,
            decoration: InputDecoration(
              hintText: 'Or paste your resume text here for review...',
              alignLabelWithHint: true,
              filled: true,
              fillColor: theme.cardTheme.color,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),

          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _analyzeResume,
              icon: const Icon(Icons.auto_awesome_rounded),
              label: const Text('Analyze Resume'),
            ),
          ),

          if (report != null) ...[
            const SizedBox(height: 20),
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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            gradient: AppTheme.brandGradient,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'ATS Score: ${report.score}/100',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'AI Review',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      report.verdict,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (report.strengths.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Text(
                        'Strengths',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: AppTheme.accentBlue,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      ...report.strengths.map(
                        (s) => Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.check_circle_rounded,
                                size: 16,
                                color: AppTheme.accentBlue,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(s, style: theme.textTheme.bodySmall),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                    if (report.suggestions.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Text(
                        'Suggestions for Improvement',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: AppTheme.primaryPurple,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      ...report.suggestions.map(
                        (s) => Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF1F2440)
                                  : AppTheme.softPurple,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              s,
                              style: theme.textTheme.bodySmall?.copyWith(
                                height: 1.35,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
