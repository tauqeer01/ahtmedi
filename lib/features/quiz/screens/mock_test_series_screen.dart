import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/providers/exam_provider.dart';
import '../../../data/mock_data.dart';

class MockTestSeriesScreen extends StatelessWidget {
  const MockTestSeriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final examProvider = Provider.of<ExamProvider>(context);
    final config = examProvider.config;
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Text('Mock Test Series', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                    const SizedBox(width: 8),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: examProvider.isNeet ? AppColors.primarySurface : const Color(0xFFF3E8FF),
                        borderRadius: BorderRadius.circular(6)),
                      child: Text(config.name, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700,
                        color: examProvider.isNeet ? AppColors.primary : const Color(0xFF7C3AED)))),
                  ]),
                  const SizedBox(height: 4),
                  Text('${config.totalQuestions} Qs • ${config.durationMinutes} min • ${config.scoringPattern}',
                    style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary)),
                ],
              ),
            ),
            // Filter chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _FilterChip(label: 'All Tests', selected: true),
                  _FilterChip(label: 'Not Attempted', selected: false),
                  _FilterChip(label: 'Completed', selected: false),
                  _FilterChip(label: 'Biology', selected: false),
                  _FilterChip(label: 'Chemistry', selected: false),
                  _FilterChip(label: 'Physics', selected: false),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: MockData.mockTests.length,
                itemBuilder: (context, index) {
                  final test = MockData.mockTests[index];
                  final attempted = test['attempted'] as bool;
                  return _TestCard(
                    title: test['title'] as String,
                    subject: test['subject'] as String,
                    questions: test['questions'] as int,
                    duration: test['duration'] as int,
                    difficulty: test['difficulty'] as String,
                    attempted: attempted,
                    score: attempted ? test['score'] as int : null,
                    maxScore: test['maxScore'] as int,
                    onTap: () {
                      if (attempted) {
                        context.push('/results/${test['id']}');
                      } else {
                        context.push('/quiz/${test['id']}');
                      }
                    },
                    onRetake: attempted ? () => context.push('/quiz/${test['id']}') : null,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  const _FilterChip({required this.label, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        selectedColor: AppColors.primarySurface,
        backgroundColor: AppColors.surfaceVariant,
        labelStyle: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: selected ? AppColors.primary : AppColors.textSecondary,
        ),
        side: BorderSide(color: selected ? AppColors.primary.withValues(alpha: 0.3) : AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        onSelected: (_) {},
      ),
    );
  }
}

class _TestCard extends StatelessWidget {
  final String title, subject, difficulty;
  final int questions, duration, maxScore;
  final int? score;
  final bool attempted;
  final VoidCallback onTap;
  final VoidCallback? onRetake;

  const _TestCard({
    required this.title,
    required this.subject,
    required this.questions,
    required this.duration,
    required this.difficulty,
    required this.attempted,
    this.score,
    required this.maxScore,
    required this.onTap,
    this.onRetake,
  });

  Color get _difficultyColor {
    switch (difficulty) {
      case 'Easy':
        return AppColors.success;
      case 'Hard':
        return AppColors.error;
      default:
        return AppColors.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(title, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _difficultyColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(difficulty, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: _difficultyColor)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(subject, style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(height: 12),
            Row(
              children: [
                _InfoPill(icon: Icons.help_outline, text: '$questions Qs'),
                const SizedBox(width: 12),
                _InfoPill(icon: Icons.schedule, text: '${duration}m'),
                const Spacer(),
                if (attempted && score != null) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primarySurface,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$score/$maxScore',
                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: onRetake,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.replay_rounded, size: 14, color: Colors.white),
                        const SizedBox(width: 4),
                        Text('Retake', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
                      ]),
                    ),
                  ),
                ] else
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Start Test',
                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoPill({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.textTertiary),
        const SizedBox(width: 4),
        Text(text, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }
}
