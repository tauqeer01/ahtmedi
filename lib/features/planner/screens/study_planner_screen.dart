import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class StudyPlannerScreen extends StatelessWidget {
  const StudyPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Smart Study Planner', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Calendar strip
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                _DayChip(day: 'M', date: '3', selected: false),
                _DayChip(day: 'T', date: '4', selected: true),
                _DayChip(day: 'W', date: '5', selected: false),
                _DayChip(day: 'T', date: '6', selected: false),
                _DayChip(day: 'F', date: '7', selected: false),
                _DayChip(day: 'S', date: '8', selected: false),
                _DayChip(day: 'S', date: '9', selected: false),
              ]),
            ),
            const SizedBox(height: 20),
            Text('Weekly Schedule', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            ...MockData.weeklySchedule.map((day) => Container(
              margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(day['day'] as String, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.primary)),
                const SizedBox(height: 8),
                ...(day['tasks'] as List).map((task) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(children: [
                    const Icon(Icons.circle, size: 6, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Text(task as String, style: GoogleFonts.inter(fontSize: 13, color: AppColors.textPrimary)),
                  ]),
                )),
              ]),
            )),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _DayChip extends StatelessWidget {
  final String day, date; final bool selected;
  const _DayChip({required this.day, required this.date, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40, padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(color: selected ? AppColors.primary : Colors.transparent, borderRadius: BorderRadius.circular(10)),
      child: Column(children: [
        Text(day, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: selected ? Colors.white : AppColors.textTertiary)),
        const SizedBox(height: 4),
        Text(date, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: selected ? Colors.white : AppColors.textPrimary)),
      ]),
    );
  }
}
