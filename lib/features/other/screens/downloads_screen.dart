import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class DownloadsScreen extends StatelessWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Downloads', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: Column(
        children: [
          Container(margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(12)),
            child: Row(children: [
              const Icon(Icons.download_done_rounded, color: AppColors.primary, size: 28),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${MockData.downloads.length} Files Downloaded', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.primary)),
                Text('Total size: 245 MB', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
              ])),
            ])),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: MockData.downloads.length,
              itemBuilder: (context, index) {
                final d = MockData.downloads[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                  child: Row(children: [
                    Container(width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: (d['type'] == 'PDF' ? AppColors.error : AppColors.primary).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                      child: Icon(d['type'] == 'PDF' ? Icons.picture_as_pdf : Icons.play_circle, 
                        color: d['type'] == 'PDF' ? AppColors.error : AppColors.primary, size: 20)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(d['title'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                      Text('${d['subject']} • ${d['size']}', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
                    ])),
                    IconButton(icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20), onPressed: () {}),
                  ]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
