import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../../core/theme/app_colors.dart';

class ResultsReviewScreen extends StatelessWidget {
  final String testId;
  const ResultsReviewScreen({super.key, required this.testId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => context.go('/home'),
                          child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                        ),
                        const Spacer(),
                        Text('Results', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
                        const Spacer(),
                        const SizedBox(width: 20),
                      ],
                    ),
                    const SizedBox(height: 24),
                    CircularPercentIndicator(
                      radius: 60,
                      lineWidth: 8,
                      percent: 0.72,
                      center: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('520', style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white)),
                          Text('/720', style: GoogleFonts.inter(fontSize: 14, color: Colors.white.withValues(alpha: 0.7))),
                        ],
                      ),
                      progressColor: Colors.white,
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      circularStrokeCap: CircularStrokeCap.round,
                    ),
                    const SizedBox(height: 16),
                    Text('Excellent Performance!', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                    const SizedBox(height: 8),
                    Text('You scored better than 78% of students', style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.8))),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Stats grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    _ResultStat(label: 'Correct', value: '130', color: AppColors.success, icon: Icons.check_circle),
                    const SizedBox(width: 12),
                    _ResultStat(label: 'Incorrect', value: '35', color: AppColors.error, icon: Icons.cancel),
                    const SizedBox(width: 12),
                    _ResultStat(label: 'Skipped', value: '15', color: AppColors.warning, icon: Icons.remove_circle),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Time & Accuracy
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    _ResultStat(label: 'Time Taken', value: '2h 45m', color: AppColors.info, icon: Icons.schedule),
                    const SizedBox(width: 12),
                    _ResultStat(label: 'Accuracy', value: '82%', color: AppColors.primary, icon: Icons.track_changes),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Subject-wise breakdown
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Subject-wise Breakdown', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                    const SizedBox(height: 12),
                    _SubjectBreakdown(subject: 'Biology', score: 200, maxScore: 360, color: AppColors.biology),
                    _SubjectBreakdown(subject: 'Chemistry', score: 180, maxScore: 360, color: AppColors.chemistry),
                    _SubjectBreakdown(subject: 'Physics', score: 140, maxScore: 360, color: AppColors.physics),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Actions
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () => context.push('/review-solutions/$testId'),
                        icon: const Icon(Icons.visibility_rounded),
                        label: const Text('Review Solutions'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton.icon(
                        onPressed: () => context.push('/performance'),
                        icon: const Icon(Icons.insights_rounded),
                        label: const Text('View Analytics'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton.icon(
                        onPressed: () => context.go('/home'),
                        icon: const Icon(Icons.home_rounded),
                        label: const Text('Go to Dashboard'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultStat extends StatelessWidget {
  final String label, value;
  final Color color;
  final IconData icon;
  const _ResultStat({required this.label, required this.value, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(value, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: color)),
            const SizedBox(height: 2),
            Text(label, style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}

class _SubjectBreakdown extends StatelessWidget {
  final String subject;
  final int score, maxScore;
  final Color color;
  const _SubjectBreakdown({required this.subject, required this.score, required this.maxScore, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              subject == 'Biology'
                  ? Icons.biotech_rounded
                  : subject == 'Chemistry'
                      ? Icons.science_rounded
                      : Icons.bolt_rounded,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(subject, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                const SizedBox(height: 6),
                LinearPercentIndicator(
                  padding: EdgeInsets.zero,
                  lineHeight: 6,
                  percent: score / maxScore,
                  backgroundColor: color.withValues(alpha: 0.15),
                  progressColor: color,
                  barRadius: const Radius.circular(3),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text('$score/$maxScore', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: color)),
        ],
      ),
    );
  }
}
