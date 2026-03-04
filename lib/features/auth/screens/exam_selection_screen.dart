import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/providers/exam_provider.dart';

class ExamSelectionScreen extends StatelessWidget {
  const ExamSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Logo area
              Container(
                width: 72, height: 72,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 6))],
                ),
                child: const Icon(Icons.medical_services_rounded, color: Colors.white, size: 36),
              ),
              const SizedBox(height: 24),
              Text('Choose Your Exam', style: GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
              const SizedBox(height: 8),
              Text('Select the exam you\'re preparing for.\nYou can switch anytime from Settings.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
              const SizedBox(height: 40),

              // NEET Card
              _ExamCard(
                examType: ExamType.neet,
                title: 'NEET',
                subtitle: 'National Eligibility cum Entrance Test',
                description: 'For MBBS & BDS admission in India',
                icon: Icons.school_rounded,
                gradient: const LinearGradient(
                  colors: [Color(0xFF0056B2), Color(0xFF2196F3)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                features: ['200 MCQs • 200 min', 'Scoring: +4 / -1', 'Physics, Chemistry, Biology'],
              ),
              const SizedBox(height: 16),

              // FMGE Card
              _ExamCard(
                examType: ExamType.fmge,
                title: 'FMGE',
                subtitle: 'Foreign Medical Graduate Examination',
                description: 'MCI Screening Test for foreign MBBS graduates',
                icon: Icons.public_rounded,
                gradient: const LinearGradient(
                  colors: [Color(0xFF7C3AED), Color(0xFFA855F7)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                features: ['300 MCQs • 150 min', 'Scoring: +1 / 0 (No negative)', '19 Clinical & Pre-clinical subjects'],
              ),

              const Spacer(),
              Text('You can always switch your exam from Profile > Settings',
                style: GoogleFonts.inter(fontSize: 12, color: AppColors.textTertiary)),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExamCard extends StatelessWidget {
  final ExamType examType;
  final String title, subtitle, description;
  final IconData icon;
  final LinearGradient gradient;
  final List<String> features;

  const _ExamCard({
    required this.examType, required this.title, required this.subtitle,
    required this.description, required this.icon, required this.gradient, required this.features,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Provider.of<ExamProvider>(context, listen: false).selectExam(examType);
        context.go('/home');
      },
      child: Container(
        width: double.infinity, padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: gradient, borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: gradient.colors.first.withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 6))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(width: 48, height: 48,
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(14)),
              child: Icon(icon, color: Colors.white, size: 26)),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
              Text(subtitle, style: GoogleFonts.inter(fontSize: 12, color: Colors.white.withValues(alpha: 0.85))),
            ])),
            Container(width: 40, height: 40,
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
              child: const Icon(Icons.arrow_forward, color: Colors.white, size: 20)),
          ]),
          const SizedBox(height: 14),
          Text(description, style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.9))),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 6, children: features.map((f) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(8)),
            child: Text(f, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.white)),
          )).toList()),
        ]),
      ),
    );
  }
}
