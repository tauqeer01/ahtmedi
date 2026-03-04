import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/providers/exam_provider.dart';

class PreviousYearQuestionsScreen extends StatelessWidget {
  const PreviousYearQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final examProvider = Provider.of<ExamProvider>(context);
    final config = examProvider.config;
    final pyqYears = examProvider.pyqYears;
    final subjects = config.allSubjects;

    return Scaffold(
      appBar: AppBar(
        title: Text('${config.name} PYQ', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Header Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: examProvider.isNeet
                ? AppColors.primaryGradient
                : const LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFFA855F7)]),
              borderRadius: BorderRadius.circular(16)),
            child: Row(children: [
              Icon(examProvider.isNeet ? Icons.history_edu : Icons.public, color: Colors.white, size: 40),
              const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${config.name} PYQ Bank', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 4),
                Text('Practice with actual ${config.name} questions', style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.85))),
                const SizedBox(height: 4),
                Text('${config.totalQuestions} Qs • ${config.durationMinutes} min • ${config.scoringPattern}',
                  style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white.withValues(alpha: 0.7))),
              ])),
            ]),
          ),
          const SizedBox(height: 20),

          // Quick Stats
          Row(children: [
            _QuickStat(value: '${pyqYears.length}', label: 'Total Years', icon: Icons.quiz,
              color: examProvider.isNeet ? AppColors.primary : const Color(0xFF7C3AED)),
            const SizedBox(width: 10),
            _QuickStat(value: '${pyqYears.where((y) => y['attempted'] == true).length}/${pyqYears.length}',
              label: 'Attempted', icon: Icons.check_circle, color: AppColors.success),
          ]),
          const SizedBox(height: 20),

          // Subject wise practice
          Text('Practice by Subject', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: subjects.take(examProvider.isNeet ? 3 : 6).map((s) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _SubjectButton(name: s.name, color: s.color, questions: s.questions),
            )).toList()),
          ),
          const SizedBox(height: 24),

          // Year-wise listing
          Text('Practice by Year', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          const SizedBox(height: 12),
          ...pyqYears.map((pyq) => _YearCard(
            year: pyq['year'] as String,
            questions: pyq['questions'] as int,
            attempted: pyq['attempted'] as bool,
            score: pyq['score'] as int?,
            maxScore: config.maxScore,
            onTap: () => context.push('/quiz/pyq-${(pyq['year'] as String).split(' ').last}'),
          )),
        ]),
      ),
    );
  }
}

class _QuickStat extends StatelessWidget {
  final String value, label; final IconData icon; final Color color;
  const _QuickStat({required this.value, required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(child: Container(padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 10),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: color)),
          Text(label, style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary)),
        ]),
      ])));
  }
}

class _SubjectButton extends StatelessWidget {
  final String name; final Color color; final int questions;
  const _SubjectButton({required this.name, required this.color, required this.questions});

  @override
  Widget build(BuildContext context) {
    return Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: Column(children: [
        Container(width: 36, height: 36,
          decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(Icons.book, color: color, size: 18)),
        const SizedBox(height: 6),
        Text(name, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        Text('$questions Qs', style: GoogleFonts.inter(fontSize: 10, color: AppColors.textSecondary)),
      ]));
  }
}

class _YearCard extends StatelessWidget {
  final String year; final int questions; final bool attempted; final int? score; final int maxScore;
  final VoidCallback onTap;
  const _YearCard({required this.year, required this.questions, required this.attempted, this.score,
    required this.maxScore, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
        child: Row(children: [
          Container(padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.description, color: AppColors.primary, size: 22)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(year, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            Text('$questions Questions', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
          ])),
          if (attempted) Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: AppColors.successLight, borderRadius: BorderRadius.circular(8)),
            child: Text('$score/$maxScore', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.success)))
          else Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
            child: Text('Start', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white))),
        ]),
      ),
    );
  }
}
