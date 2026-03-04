import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class StudyMaterialListScreen extends StatelessWidget {
  final int subjectIndex;
  const StudyMaterialListScreen({super.key, required this.subjectIndex});

  @override
  Widget build(BuildContext context) {
    final subject = MockData.subjects[subjectIndex];
    final chapters = (subject['chapters'] as List).cast<Map<String, dynamic>>();
    final color = Color(subject['color'] as int);
    final lightColor = Color(subject['lightColor'] as int);

    return Scaffold(
      appBar: AppBar(
        title: Text(subject['name'] as String, style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: chapters.length,
        itemBuilder: (context, index) {
          final ch = chapters[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
            child: Row(
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(color: lightColor, borderRadius: BorderRadius.circular(10)),
                  child: Center(child: Text('${index + 1}', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: color))),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ch['name'] as String, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                      const SizedBox(height: 4),
                      Text('${ch['topics']} topics', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
                    ],
                  ),
                ),
                CircularPercentIndicator(
                  radius: 20, lineWidth: 3.5,
                  percent: ch['progress'] as double,
                  center: Text('${((ch['progress'] as double) * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: color)),
                  progressColor: color,
                  backgroundColor: lightColor,
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => context.push('/study-reading/ch$index'),
                  child: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textTertiary),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
