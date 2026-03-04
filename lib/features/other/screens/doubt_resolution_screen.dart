import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class DoubtResolutionScreen extends StatelessWidget {
  const DoubtResolutionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Doubt Resolution', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: Column(
        children: [
          // Ask a doubt
          Container(
            margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(12)),
            child: Row(children: [
              const Icon(Icons.help_outline, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Have a doubt?', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                Text('Ask our expert tutors', style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.8))),
              ])),
              Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                child: Text('Ask Now', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary))),
            ]),
          ),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(alignment: Alignment.centerLeft,
              child: Text('Recent Doubts', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)))),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: MockData.doubts.length,
              itemBuilder: (context, index) {
                final doubt = MockData.doubts[index];
                final isResolved = doubt['status'] == 'resolved';
                return Container(
                  margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: (doubt['subject'] == 'Biology' ? AppColors.biology : doubt['subject'] == 'Chemistry' ? AppColors.chemistry : AppColors.physics).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6)),
                        child: Text(doubt['subject'] as String, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600,
                          color: doubt['subject'] == 'Biology' ? AppColors.biology : doubt['subject'] == 'Chemistry' ? AppColors.chemistry : AppColors.physics))),
                      const Spacer(),
                      Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: isResolved ? AppColors.successLight : AppColors.warningLight, borderRadius: BorderRadius.circular(6)),
                        child: Text(isResolved ? 'Resolved' : 'Pending', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600,
                          color: isResolved ? AppColors.success : AppColors.warning))),
                    ]),
                    const SizedBox(height: 10),
                    Text(doubt['question'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                    const SizedBox(height: 4),
                    Text(doubt['date'] as String, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textTertiary)),
                    if (isResolved) ...[
                      const SizedBox(height: 10),
                      Container(padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: AppColors.successLight.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(8)),
                        child: Row(children: [
                          const Icon(Icons.check_circle, color: AppColors.success, size: 16),
                          const SizedBox(width: 8),
                          Expanded(child: Text(doubt['answer'] as String, style: GoogleFonts.inter(fontSize: 13, color: AppColors.textPrimary), maxLines: 2, overflow: TextOverflow.ellipsis)),
                        ])),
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
}
