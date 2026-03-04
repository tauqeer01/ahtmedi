import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class ActivityCenterScreen extends StatelessWidget {
  const ActivityCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Activity Center', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16), itemCount: MockData.activities.length,
        itemBuilder: (context, index) {
          final a = MockData.activities[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
            child: Row(children: [
              Container(width: 40, height: 40,
                decoration: BoxDecoration(color: _iconColor(a['type'] as String).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                child: Icon(_icon(a['type'] as String), color: _iconColor(a['type'] as String), size: 20)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(a['title'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              ])),
              Text(a['time'] as String, style: GoogleFonts.inter(fontSize: 11, color: AppColors.textTertiary)),
            ]),
          );
        },
      ),
    );
  }

  IconData _icon(String type) {
    switch (type) { case 'quiz': return Icons.assignment; case 'study': return Icons.menu_book; case 'test': return Icons.timer;
      case 'achievement': return Icons.emoji_events; default: return Icons.circle; }
  }

  Color _iconColor(String type) {
    switch (type) { case 'quiz': return AppColors.primary; case 'study': return AppColors.biology;
      case 'test': return AppColors.error; case 'achievement': return AppColors.warning; default: return AppColors.textSecondary; }
  }
}
