import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/providers/exam_provider.dart';
import '../../../data/mock_data.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    final goal = MockData.weeklyGoal;
    final stats = MockData.dashboardStats;
    final examProvider = Provider.of<ExamProvider>(context);
    final config = examProvider.config;
    final subjects = config.allSubjects;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Header
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: examProvider.isNeet
                    ? AppColors.primaryGradient
                    : const LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFFA855F7)]),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(
                    color: (examProvider.isNeet ? AppColors.primary : const Color(0xFF7C3AED)).withValues(alpha: 0.3),
                    blurRadius: 12, offset: const Offset(0, 4))],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(6)),
                              child: Text(config.name, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                            ),
                            const SizedBox(width: 8),
                            Text('${config.scoringPattern}', style: GoogleFonts.inter(fontSize: 10, color: Colors.white.withValues(alpha: 0.7))),
                          ]),
                          const SizedBox(height: 8),
                          Text('Welcome back,', style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.8))),
                          const SizedBox(height: 4),
                          Text(user['name'] as String, style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                          const SizedBox(height: 8),
                          Text(examProvider.isNeet
                            ? 'Ready to ace your medical entrance today? 🩺'
                            : 'Prepare for your MCI Screening Test! 🌍',
                            style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.85), height: 1.4)),
                        ],
                      ),
                    ),
                    Column(children: [
                      Row(children: [
                        GestureDetector(
                          onTap: () => context.push('/bookmarks'),
                          child: Container(width: 36, height: 36,
                            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                            child: const Icon(Icons.bookmark_border, color: Colors.white, size: 18)),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => context.push('/notifications'),
                          child: Stack(children: [
                            Container(width: 36, height: 36,
                              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                              child: const Icon(Icons.notifications_outlined, color: Colors.white, size: 18)),
                            Positioned(right: 0, top: 0, child: Container(width: 14, height: 14,
                              decoration: BoxDecoration(color: AppColors.error, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5)),
                              child: Center(child: Text('3', style: GoogleFonts.inter(fontSize: 8, fontWeight: FontWeight.w700, color: Colors.white))))),
                          ]),
                        ),
                      ]),
                    ]),
                  ],
                ),
              ),

              // Weekly Goal
              _SectionHeader(title: 'Weekly Goal', onTap: () => context.push('/daily-goals')),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('${goal['completed']}/${goal['target']} Questions', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                    Text('${((goal['progress'] as double) * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  ]),
                  const SizedBox(height: 12),
                  LinearPercentIndicator(padding: EdgeInsets.zero, lineHeight: 10, percent: goal['progress'] as double,
                    backgroundColor: AppColors.primarySurface, progressColor: AppColors.primary, barRadius: const Radius.circular(5), animation: true, animationDuration: 800),
                  const SizedBox(height: 10),
                  Row(children: [
                    const Icon(Icons.info_outline, size: 14, color: AppColors.info),
                    const SizedBox(width: 6),
                    Expanded(child: Text(goal['message'] as String, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary))),
                  ]),
                ]),
              ),
              const SizedBox(height: 20),

              // Study Subjects — Dynamic from ExamProvider
              _SectionHeader(title: '${config.name} Subjects', onTap: () {}),
              if (examProvider.isFmge) ...[
                // Show grouped subjects for FMGE
                ...config.subjectGroups.map((group) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      child: Text(group.name, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textTertiary))),
                    ...group.subjects.asMap().entries.map((entry) {
                      final subject = entry.value;
                      return _SubjectCard(
                        name: subject.name, subtitle: subject.subtitle,
                        questions: subject.questions, progress: subject.progress,
                        color: subject.color, lightColor: subject.lightColor,
                        iconName: subject.iconName,
                        onTap: () => context.push('/subject-progress/${subjects.indexOf(subject)}'),
                      );
                    }),
                  ],
                )),
              ] else ...[
                // Flat list for NEET
                ...subjects.asMap().entries.map((entry) {
                  final subject = entry.value;
                  return _SubjectCard(
                    name: subject.name, subtitle: subject.subtitle,
                    questions: subject.questions, progress: subject.progress,
                    color: subject.color, lightColor: subject.lightColor,
                    iconName: subject.iconName,
                    onTap: () => context.push('/subject-progress/${entry.key}'),
                  );
                }),
              ],

              const SizedBox(height: 20),

              // Stats Row
              Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(children: [
                  _StatCard(value: stats['quizzesCompleted'].toString(), label: 'Quizzes Done', icon: Icons.assignment_turned_in_rounded, color: AppColors.primary),
                  const SizedBox(width: 12),
                  _StatCard(value: stats['studyTimeWeek'] as String, label: 'Study This Week', icon: Icons.schedule_rounded, color: AppColors.accent),
                ])),
              const SizedBox(height: 20),

              // Quick Actions
              _SectionHeader(title: 'Quick Actions', onTap: () {}),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(children: [
                  _QuickAction(icon: Icons.play_arrow_rounded, label: 'Mock Test', color: AppColors.primary, onTap: () => context.push('/tests')),
                  const SizedBox(width: 12),
                  _QuickAction(icon: Icons.history_edu_rounded, label: 'PYQ', color: AppColors.error, onTap: () => context.push('/previous-year-questions')),
                  const SizedBox(width: 12),
                  _QuickAction(icon: Icons.school_rounded, label: 'Practice', color: AppColors.success, onTap: () => context.push('/practice-mode')),
                  const SizedBox(width: 12),
                  _QuickAction(icon: Icons.insights_rounded, label: 'Analytics', color: AppColors.chemistry, onTap: () => context.push('/performance')),
                ])),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title; final VoidCallback onTap;
  const _SectionHeader({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(title, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        GestureDetector(onTap: onTap, child: Text('See All', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary))),
      ]));
  }
}

class _SubjectCard extends StatelessWidget {
  final String name, subtitle, iconName; final int questions; final double progress;
  final Color color, lightColor; final VoidCallback onTap;

  const _SubjectCard({required this.name, required this.subtitle, required this.questions,
    required this.progress, required this.color, required this.lightColor,
    required this.iconName, required this.onTap});

  IconData _getIcon() {
    switch (iconName) {
      case 'biotech': return Icons.biotech_rounded;
      case 'science': return Icons.science_rounded;
      case 'bolt': return Icons.bolt_rounded;
      case 'accessibility_new': return Icons.accessibility_new;
      case 'monitor_heart': return Icons.monitor_heart;
      case 'medication': return Icons.medication;
      case 'bug_report': return Icons.bug_report;
      case 'gavel': return Icons.gavel;
      case 'local_hospital': return Icons.local_hospital;
      case 'cut': return Icons.cut;
      case 'pregnant_woman': return Icons.pregnant_woman;
      case 'child_care': return Icons.child_care;
      case 'visibility': return Icons.visibility;
      case 'hearing': return Icons.hearing;
      case 'groups': return Icons.groups;
      default: return Icons.book;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
        child: Row(children: [
          Container(width: 44, height: 44,
            decoration: BoxDecoration(color: lightColor, borderRadius: BorderRadius.circular(11)),
            child: Icon(_getIcon(), color: color, size: 22)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
            const SizedBox(height: 2),
            Text('$subtitle • $questions Qs', style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary)),
          ])),
          CircularPercentIndicator(radius: 20, lineWidth: 3.5, percent: progress,
            center: Text('${(progress * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: color)),
            progressColor: color, backgroundColor: lightColor),
        ])));
  }
}

class _StatCard extends StatelessWidget {
  final String value, label; final IconData icon; final Color color;
  const _StatCard({required this.value, required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(child: Container(padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 10),
        Text(value, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        const SizedBox(height: 4),
        Text(label, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
      ])));
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon; final String label; final Color color; final VoidCallback onTap;
  const _QuickAction({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(child: GestureDetector(onTap: onTap,
      child: Column(children: [
        Container(width: 52, height: 52,
          decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(14)),
          child: Icon(icon, color: color, size: 24)),
        const SizedBox(height: 8),
        Text(label, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
      ])));
  }
}
