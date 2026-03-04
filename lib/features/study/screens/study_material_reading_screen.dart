import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

class StudyMaterialReadingScreen extends StatelessWidget {
  final String materialId;
  const StudyMaterialReadingScreen({super.key, required this.materialId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cell Biology', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
        actions: [
          IconButton(icon: const Icon(Icons.bookmark_border), onPressed: () {}),
          IconButton(icon: const Icon(Icons.text_increase), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(20)),
              child: Text('Chapter 1', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary)),
            ),
            const SizedBox(height: 16),
            Text('Cell: The Unit of Life', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 20),
            _ContentSection(
              title: 'Introduction to Cell Biology',
              content: 'All living organisms are composed of cells. A cell is the basic structural and functional unit of life. The study of cells is called cell biology or cytology.\n\nCells were first discovered by Robert Hooke in 1665, when he observed thin slices of cork under a simple magnifying device. He described them as tiny rectangular rooms, similar to the cells occupied by monks in a monastery.',
            ),
            _ContentSection(
              title: 'Cell Theory',
              content: 'The cell theory was proposed by Matthias Schleiden and Theodor Schwann in 1838-39. Key postulates:\n\n• All living organisms are composed of cells and cell products\n• The cell is the basic unit of life\n• All cells arise from pre-existing cells (added by Rudolf Virchow)\n\nThis theory is one of the foundational principles of biology and has been modified and expanded over time.',
            ),
            _ContentSection(
              title: 'Types of Cells',
              content: 'Cells are broadly classified into two types:\n\n1. Prokaryotic Cells: Lack a well-defined nucleus and membrane-bound organelles. Examples include bacteria and archaea.\n\n2. Eukaryotic Cells: Have a well-defined nucleus enclosed by a nuclear membrane and contain membrane-bound organelles. Examples include plant cells, animal cells, and fungi.',
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.warningLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb, color: AppColors.warning, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Key Point', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.warning)),
                        const SizedBox(height: 4),
                        Text('Remember: Prokaryotic = Pro (before) + Karyon (nucleus), meaning "before nucleus"',
                            style: GoogleFonts.inter(fontSize: 13, color: AppColors.textPrimary)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, -2))],
        ),
        child: Row(
          children: [
            Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('Previous'))),
            const SizedBox(width: 12),
            Expanded(child: ElevatedButton(onPressed: () {}, child: const Text('Next Chapter'))),
          ],
        ),
      ),
    );
  }
}

class _ContentSection extends StatelessWidget {
  final String title, content;
  const _ContentSection({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.primary)),
          const SizedBox(height: 10),
          Text(content, style: GoogleFonts.inter(fontSize: 15, color: AppColors.textPrimary, height: 1.7)),
        ],
      ),
    );
  }
}
