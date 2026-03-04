import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class DailyGoalsScreen extends StatefulWidget {
  const DailyGoalsScreen({super.key});

  @override
  State<DailyGoalsScreen> createState() => _DailyGoalsScreenState();
}

class _DailyGoalsScreenState extends State<DailyGoalsScreen> {
  late List<bool> _checked;

  @override
  void initState() {
    super.initState();
    _checked = MockData.dailyGoals.map((g) => g['completed'] as bool).toList();
  }

  int get _completedCount => _checked.where((c) => c).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daily Study Goals', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Progress card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(16)),
              child: Row(children: [
                CircularPercentIndicator(radius: 36, lineWidth: 5, percent: _completedCount / _checked.length,
                  center: Text('${_completedCount}/${_checked.length}', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                  progressColor: Colors.white, backgroundColor: Colors.white.withValues(alpha: 0.2), circularStrokeCap: CircularStrokeCap.round),
                const SizedBox(width: 20),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Today\'s Progress', style: GoogleFonts.inter(fontSize: 14, color: Colors.white.withValues(alpha: 0.8))),
                  const SizedBox(height: 4),
                  Text('${((_completedCount / _checked.length) * 100).toInt()}% Complete', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text('🔥 45 day streak!', style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.85))),
                ])),
              ]),
            ),
            const SizedBox(height: 24),

            Align(alignment: Alignment.centerLeft,
              child: Text('Today\'s Tasks', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary))),
            const SizedBox(height: 12),
            ...MockData.dailyGoals.asMap().entries.map((entry) {
              final i = entry.key;
              final goal = entry.value;
              final subjectColor = goal['subject'] == 'Biology' ? AppColors.biology : goal['subject'] == 'Chemistry' ? AppColors.chemistry : goal['subject'] == 'Physics' ? AppColors.physics : AppColors.primary;
              return Container(
                margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _checked[i] ? AppColors.successLight.withValues(alpha: 0.5) : AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _checked[i] ? AppColors.success.withValues(alpha: 0.3) : AppColors.border),
                ),
                child: Row(children: [
                  GestureDetector(
                    onTap: () => setState(() => _checked[i] = !_checked[i]),
                    child: Container(width: 28, height: 28,
                      decoration: BoxDecoration(
                        color: _checked[i] ? AppColors.success : Colors.transparent,
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(color: _checked[i] ? AppColors.success : AppColors.border, width: 2),
                      ),
                      child: _checked[i] ? const Icon(Icons.check, color: Colors.white, size: 18) : null),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(goal['task'] as String, style: GoogleFonts.inter(
                      fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
                      decoration: _checked[i] ? TextDecoration.lineThrough : null)),
                    const SizedBox(height: 2),
                    Row(children: [
                      Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: subjectColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
                        child: Text(goal['subject'] as String, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: subjectColor))),
                      const SizedBox(width: 8),
                      Text(goal['duration'] as String, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textTertiary)),
                    ]),
                  ])),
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
