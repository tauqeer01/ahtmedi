import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class BookmarkedQuestionsScreen extends StatelessWidget {
  const BookmarkedQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookmarks = MockData.bookmarkedQuestions;
    return Scaffold(
      appBar: AppBar(
        title: Text('Bookmarked Questions', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
        actions: [
          Padding(padding: const EdgeInsets.only(right: 12),
            child: Center(child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(12)),
              child: Text('${bookmarks.length} saved', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary))))),
        ],
      ),
      body: bookmarks.isEmpty
          ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.bookmark_border, size: 64, color: AppColors.textTertiary),
              const SizedBox(height: 12),
              Text('No bookmarked questions', style: GoogleFonts.inter(fontSize: 16, color: AppColors.textSecondary)),
              Text('Tap the bookmark icon during quizzes to save questions', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textTertiary)),
            ]))
          : Column(
              children: [
                // Filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.all(16),
                  child: Row(children: [
                    _FilterChip(label: 'All', selected: true),
                    const SizedBox(width: 8),
                    _FilterChip(label: 'Biology', selected: false),
                    const SizedBox(width: 8),
                    _FilterChip(label: 'Chemistry', selected: false),
                    const SizedBox(width: 8),
                    _FilterChip(label: 'Physics', selected: false),
                  ]),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: bookmarks.length,
                    itemBuilder: (context, index) {
                      final q = bookmarks[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surface, borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(children: [
                            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: _subjectColor(q['subject'] as String).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(6)),
                              child: Text(q['subject'] as String, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600,
                                color: _subjectColor(q['subject'] as String)))),
                            const SizedBox(width: 8),
                            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(6)),
                              child: Text(q['topic'] as String, style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary))),
                            const Spacer(),
                            Icon(Icons.bookmark, color: AppColors.warning, size: 22),
                          ]),
                          const SizedBox(height: 12),
                          Text(q['question'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary, height: 1.4)),
                          const SizedBox(height: 12),
                          // Correct answer
                          Container(padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(color: AppColors.successLight, borderRadius: BorderRadius.circular(8)),
                            child: Row(children: [
                              const Icon(Icons.check_circle, color: AppColors.success, size: 16),
                              const SizedBox(width: 8),
                              Expanded(child: Text('Answer: ${(q['options'] as List)[q['correct'] as int]}',
                                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.success))),
                            ])),
                          if (q['year'] != null) ...[
                            const SizedBox(height: 8),
                            Text(q['year'] as String, style: GoogleFonts.inter(fontSize: 11, color: AppColors.textTertiary)),
                          ],
                        ]),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }

  Color _subjectColor(String subject) {
    switch (subject) { case 'Biology': return AppColors.biology; case 'Chemistry': return AppColors.chemistry;
      case 'Physics': return AppColors.physics; default: return AppColors.primary; }
  }
}

class _FilterChip extends StatelessWidget {
  final String label; final bool selected;
  const _FilterChip({required this.label, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: selected ? AppColors.primary : AppColors.border)),
      child: Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: selected ? Colors.white : AppColors.textSecondary)));
  }
}
