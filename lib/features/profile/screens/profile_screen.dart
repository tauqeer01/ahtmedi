import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/providers/exam_provider.dart';
import '../../../data/mock_data.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    final examProvider = Provider.of<ExamProvider>(context);
    final config = examProvider.config;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 16),
              // Avatar and name
              CircleAvatar(radius: 44, backgroundColor: AppColors.primarySurface,
                child: Text((user['name'] as String).substring(0, 1), style: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.primary))),
              const SizedBox(height: 12),
              Text(user['name'] as String, style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
              const SizedBox(height: 4),
              Text(user['email'] as String, style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary)),
              const SizedBox(height: 6),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.warningLight, borderRadius: BorderRadius.circular(20)),
                  child: Text('⭐ ${user['subscription']}', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.warning))),
                const SizedBox(width: 8),
                Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: examProvider.isNeet ? AppColors.primarySurface : const Color(0xFFF3E8FF),
                    borderRadius: BorderRadius.circular(20)),
                  child: Text('📝 ${config.name}', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600,
                    color: examProvider.isNeet ? AppColors.primary : const Color(0xFF7C3AED)))),
              ]),
              const SizedBox(height: 16),

              // Switch Exam Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16), padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: examProvider.isNeet
                    ? AppColors.primaryGradient
                    : const LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFFA855F7)]),
                  borderRadius: BorderRadius.circular(12)),
                child: Row(children: [
                  Icon(examProvider.isNeet ? Icons.school : Icons.public, color: Colors.white, size: 22),
                  const SizedBox(width: 10),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Preparing for ${config.name}', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
                    Text(config.fullName, style: GoogleFonts.inter(fontSize: 11, color: Colors.white.withValues(alpha: 0.8))),
                  ])),
                  GestureDetector(
                    onTap: () => _showSwitchDialog(context, examProvider),
                    child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(8)),
                      child: Text('Switch', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white))),
                  ),
                ]),
              ),
              const SizedBox(height: 16),

              // Stats row
              Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(children: [
                  _StatBox(value: '${user['totalQuizzes']}', label: 'Quizzes'),
                  const SizedBox(width: 10),
                  _StatBox(value: '${user['streak']}', label: 'Day Streak'),
                  const SizedBox(width: 10),
                  _StatBox(value: '#${user['rank']}', label: 'Rank'),
                ])),
              const SizedBox(height: 24),

              // Menu items
              _MenuItem(icon: Icons.person_outline, label: 'Edit Profile', onTap: () => context.push('/edit-profile')),
              _MenuItem(icon: Icons.insights_rounded, label: 'Performance Analytics', onTap: () => context.push('/performance')),
              _MenuItem(icon: Icons.calendar_today, label: 'Study Planner', onTap: () => context.push('/planner')),
              _MenuItem(icon: Icons.download_rounded, label: 'My Downloads', onTap: () => context.push('/downloads')),
              _MenuItem(icon: Icons.workspace_premium, label: 'Premium Plans', onTap: () => context.push('/premium-plans')),
              _MenuItem(icon: Icons.card_giftcard, label: 'Refer & Earn', onTap: () => context.push('/referral')),
              _MenuItem(icon: Icons.help_outline, label: 'Doubt Resolution', onTap: () => context.push('/doubt-resolution')),
              _MenuItem(icon: Icons.more_horiz, label: 'More', onTap: () => context.push('/more-menu')),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  void _showSwitchDialog(BuildContext context, ExamProvider examProvider) {
    final targetExam = examProvider.isNeet ? 'FMGE' : 'NEET';
    showDialog(context: context, builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text('Switch to $targetExam?', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
      content: Text('Your progress will be saved. Content and subjects will change to $targetExam format.', style: GoogleFonts.inter()),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () { examProvider.switchExam(); Navigator.pop(ctx); },
          child: Text('Switch to $targetExam'),
        ),
      ],
    ));
  }
}

class _StatBox extends StatelessWidget {
  final String value, label;
  const _StatBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(child: Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: Column(children: [
        Text(value, style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.primary)),
        const SizedBox(height: 4),
        Text(label, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
      ]),
    ));
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon; final String label; final VoidCallback onTap;
  const _MenuItem({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(children: [
          Icon(icon, color: AppColors.textSecondary, size: 22),
          const SizedBox(width: 16),
          Expanded(child: Text(label, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textPrimary))),
          const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textTertiary),
        ]),
      ),
    );
  }
}
