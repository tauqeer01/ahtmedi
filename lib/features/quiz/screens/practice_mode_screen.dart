import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class PracticeModeScreen extends StatefulWidget {
  const PracticeModeScreen({super.key});

  @override
  State<PracticeModeScreen> createState() => _PracticeModeScreenState();
}

class _PracticeModeScreenState extends State<PracticeModeScreen> {
  String _selectedSubject = 'All';
  int _questionCount = 20;

  List<Map<String, dynamic>> get filteredTopics {
    if (_selectedSubject == 'All') return MockData.practiceTopics;
    return MockData.practiceTopics.where((t) => t['subject'] == _selectedSubject).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Practice Mode', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: Column(
        children: [
          // Subject Filter
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Row(children: ['All', 'Biology', 'Chemistry', 'Physics'].map((s) =>
              Padding(padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedSubject = s),
                  child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: _selectedSubject == s ? AppColors.primary : AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _selectedSubject == s ? AppColors.primary : AppColors.border)),
                    child: Text(s, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500,
                      color: _selectedSubject == s ? Colors.white : AppColors.textSecondary))),
                )),
            ).toList()),
          ),

          // Question Count Selector
          Container(
            margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(12)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Number of Questions', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.primary)),
              const SizedBox(height: 10),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [10, 20, 30, 50].map((n) =>
                GestureDetector(
                  onTap: () => setState(() => _questionCount = n),
                  child: Container(
                    width: 56, height: 40,
                    decoration: BoxDecoration(
                      color: _questionCount == n ? AppColors.primary : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: _questionCount == n ? AppColors.primary : AppColors.border)),
                    child: Center(child: Text('$n', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600,
                      color: _questionCount == n ? Colors.white : AppColors.textPrimary))),
                  ),
                ),
              ).toList()),
            ]),
          ),

          // Chapter-wise Topics
          Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(alignment: Alignment.centerLeft,
              child: Text('Choose a Topic', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)))),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredTopics.length,
              itemBuilder: (context, index) {
                final chapter = filteredTopics[index];
                final topics = (chapter['topics'] as List).cast<Map<String, dynamic>>();
                return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Padding(padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(children: [
                      Container(width: 4, height: 20,
                        decoration: BoxDecoration(color: _subjectColor(chapter['subject'] as String), borderRadius: BorderRadius.circular(2))),
                      const SizedBox(width: 8),
                      Text('${chapter['chapter']}', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                      const SizedBox(width: 8),
                      Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: _subjectColor(chapter['subject'] as String).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
                        child: Text(chapter['subject'] as String, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600,
                          color: _subjectColor(chapter['subject'] as String)))),
                    ])),
                  ...topics.map((topic) => GestureDetector(
                    onTap: () => context.push('/quiz/practice'),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                      child: Row(children: [
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(topic['name'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                          Text('${topic['questions']} Questions', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
                        ])),
                        Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: _difficultyColor(topic['difficulty'] as String).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6)),
                          child: Text(topic['difficulty'] as String, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600,
                            color: _difficultyColor(topic['difficulty'] as String)))),
                        const SizedBox(width: 10),
                        Container(padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                          child: const Icon(Icons.play_arrow, color: Colors.white, size: 18)),
                      ]),
                    ),
                  )),
                ]);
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

  Color _difficultyColor(String d) {
    switch (d) { case 'Easy': return AppColors.success; case 'Medium': return AppColors.warning;
      case 'Hard': return AppColors.error; default: return AppColors.textSecondary; }
  }
}
