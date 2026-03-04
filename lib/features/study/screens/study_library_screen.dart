import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class StudyLibraryScreen extends StatelessWidget {
  const StudyLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Study Library', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                    const SizedBox(height: 4),
                    Text('Access all your study materials', style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary)),
                  ],
                ),
              ),
              // Search bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search materials...',
                    prefixIcon: const Icon(Icons.search, color: AppColors.textTertiary),
                    filled: true,
                    fillColor: AppColors.surfaceVariant,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Subject sections
              ...MockData.subjects.asMap().entries.map((entry) {
                final i = entry.key;
                final subject = entry.value;
                return _SubjectSection(
                  name: subject['name'] as String,
                  color: Color(subject['color'] as int),
                  lightColor: Color(subject['lightColor'] as int),
                  chapters: (subject['chapters'] as List).cast<Map<String, dynamic>>(),
                  onViewAll: () => context.push('/study-materials/$i'),
                );
              }),
              const SizedBox(height: 16),

              // Recent materials
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text('Recent Materials', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
              ),
              const SizedBox(height: 12),
              ...MockData.studyMaterials.take(4).map((m) => _MaterialCard(
                    title: m['title'] as String,
                    subject: m['subject'] as String,
                    type: m['type'] as String,
                    progress: m['progress'] as double,
                    onTap: () {
                      if (m['type'] == 'Video') {
                        context.push('/video-lesson/${m['id']}');
                      } else {
                        context.push('/study-reading/${m['id']}');
                      }
                    },
                  )),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _SubjectSection extends StatelessWidget {
  final String name;
  final Color color, lightColor;
  final List<Map<String, dynamic>> chapters;
  final VoidCallback onViewAll;

  const _SubjectSection({required this.name, required this.color, required this.lightColor, required this.chapters, required this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 32, height: 32,
                      decoration: BoxDecoration(color: lightColor, borderRadius: BorderRadius.circular(8)),
                      child: Icon(
                        name == 'Biology' ? Icons.biotech : name == 'Chemistry' ? Icons.science : Icons.bolt,
                        color: color, size: 18,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(name, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                  ],
                ),
                GestureDetector(
                  onTap: onViewAll,
                  child: Text('View All', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: chapters.length.clamp(0, 4),
              itemBuilder: (ctx, i) {
                final ch = chapters[i];
                return Container(
                  width: 140,
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: lightColor.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: color.withValues(alpha: 0.2)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(ch['name'] as String, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary), maxLines: 2, overflow: TextOverflow.ellipsis),
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(3),
                              child: LinearProgressIndicator(
                                value: ch['progress'] as double,
                                backgroundColor: color.withValues(alpha: 0.15),
                                valueColor: AlwaysStoppedAnimation(color),
                                minHeight: 4,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text('${((ch['progress'] as double) * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: color)),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _MaterialCard extends StatelessWidget {
  final String title, subject, type;
  final double progress;
  final VoidCallback onTap;

  const _MaterialCard({required this.title, required this.subject, required this.type, required this.progress, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface, borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 42, height: 42,
              decoration: BoxDecoration(
                color: type == 'Video' ? AppColors.errorLight : AppColors.primarySurface,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(type == 'Video' ? Icons.play_circle_rounded : Icons.picture_as_pdf_rounded, color: type == 'Video' ? AppColors.error : AppColors.primary, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                  const SizedBox(height: 2),
                  Text('$subject • $type', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ),
            Text('${(progress * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary)),
          ],
        ),
      ),
    );
  }
}
