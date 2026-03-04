import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/providers/exam_provider.dart';

class SubjectProgressScreen extends StatelessWidget {
  final int subjectIndex;
  const SubjectProgressScreen({super.key, required this.subjectIndex});

  @override
  Widget build(BuildContext context) {
    final examProvider = Provider.of<ExamProvider>(context);
    final subjects = examProvider.config.allSubjects;

    // Guard against out-of-range index
    if (subjectIndex >= subjects.length) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Subject Progress', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
          leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
        ),
        body: const Center(child: Text('Subject not found')),
      );
    }

    final subject = subjects[subjectIndex];
    final chapters = subject.chapters;
    final color = subject.color;
    final lightColor = subject.lightColor;

    return Scaffold(
      appBar: AppBar(
        title: Text('${subject.name} Progress', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall progress card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: lightColor, borderRadius: BorderRadius.circular(16)),
              child: Row(children: [
                CircularPercentIndicator(radius: 40, lineWidth: 6, percent: subject.progress,
                  center: Text('${(subject.progress * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: color)),
                  progressColor: color, backgroundColor: color.withValues(alpha: 0.2), circularStrokeCap: CircularStrokeCap.round),
                const SizedBox(width: 20),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(subject.name, style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                  const SizedBox(height: 4),
                  Text(subject.subtitle, style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary)),
                  const SizedBox(height: 8),
                  Text('${chapters.length} chapters • ${subject.questions} questions', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
                ])),
              ]),
            ),
            const SizedBox(height: 24),

            Text('Chapter-wise Progress', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            ...chapters.asMap().entries.map((entry) {
              final i = entry.key;
              final ch = entry.value;
              return Container(
                margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                child: Row(children: [
                  Container(width: 36, height: 36,
                    decoration: BoxDecoration(color: lightColor, borderRadius: BorderRadius.circular(8)),
                    child: Center(child: Text('${i + 1}', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: color)))),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(ch['name'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                    const SizedBox(height: 6),
                    LinearPercentIndicator(padding: EdgeInsets.zero, lineHeight: 6, percent: ch['progress'] as double,
                      backgroundColor: color.withValues(alpha: 0.15), progressColor: color, barRadius: const Radius.circular(3)),
                  ])),
                  const SizedBox(width: 12),
                  Text('${((ch['progress'] as double) * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: color)),
                ]),
              );
            }),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
