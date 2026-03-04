import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

class VideoLessonScreen extends StatelessWidget {
  final String materialId;
  const VideoLessonScreen({super.key, required this.materialId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Video Lesson', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: Column(
        children: [
          // Video placeholder
          Container(
            width: double.infinity, height: 220,
            color: AppColors.textPrimary,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.play_circle_filled, size: 64, color: Colors.white),
                  SizedBox(height: 8),
                  Text('Human Physiology Video Lectures', style: TextStyle(color: Colors.white, fontSize: 14)),
                ],
              ),
            ),
          ),
          // Video controls
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: AppColors.surface,
            child: Row(
              children: [
                Text('00:00', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
                Expanded(
                  child: Slider(value: 0, onChanged: (v) {}, activeColor: AppColors.primary, inactiveColor: AppColors.border),
                ),
                Text('2:30:00', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Human Physiology Video Lectures', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                  const SizedBox(height: 4),
                  Text('Biology • 2h 30m • 12 Lessons', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary)),
                  const SizedBox(height: 16),
                  Text('Lessons', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                  const SizedBox(height: 12),
                  ..._lessons.asMap().entries.map((e) => _LessonTile(
                    index: e.key + 1,
                    title: e.value['title']!,
                    duration: e.value['duration']!,
                    isPlaying: e.key == 0,
                    isCompleted: e.key < 3,
                  )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

final _lessons = [
  {'title': 'Introduction to Digestion', 'duration': '12:30'},
  {'title': 'Digestive System Overview', 'duration': '18:45'},
  {'title': 'Enzymes in Digestion', 'duration': '15:20'},
  {'title': 'Absorption of Nutrients', 'duration': '14:10'},
  {'title': 'Circulatory System', 'duration': '20:00'},
  {'title': 'Heart Structure & Function', 'duration': '16:30'},
  {'title': 'Blood Composition', 'duration': '13:45'},
  {'title': 'Respiratory System', 'duration': '17:20'},
  {'title': 'Gas Exchange', 'duration': '11:50'},
  {'title': 'Excretory System', 'duration': '15:00'},
  {'title': 'Nervous System', 'duration': '22:10'},
  {'title': 'Endocrine System', 'duration': '19:40'},
];

class _LessonTile extends StatelessWidget {
  final int index;
  final String title, duration;
  final bool isPlaying, isCompleted;
  const _LessonTile({required this.index, required this.title, required this.duration, required this.isPlaying, required this.isCompleted});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isPlaying ? AppColors.primarySurface : AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isPlaying ? AppColors.primary : AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: isCompleted ? AppColors.success : (isPlaying ? AppColors.primary : AppColors.surfaceVariant),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: isCompleted
                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                  : isPlaying
                      ? const Icon(Icons.play_arrow, color: Colors.white, size: 18)
                      : Text('$index', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: isPlaying ? FontWeight.w600 : FontWeight.w500, color: isPlaying ? AppColors.primary : AppColors.textPrimary))),
          Text(duration, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textTertiary)),
        ],
      ),
    );
  }
}
