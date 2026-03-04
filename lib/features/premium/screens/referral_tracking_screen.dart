import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class ReferralTrackingScreen extends StatelessWidget {
  const ReferralTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final referrals = (MockData.referralData['referrals'] as List).cast<Map<String, dynamic>>();
    return Scaffold(
      appBar: AppBar(
        title: Text('My Referrals', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16), itemCount: referrals.length,
        itemBuilder: (context, index) {
          final r = referrals[index];
          final isActive = r['status'] == 'active';
          return Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
            child: Row(children: [
              CircleAvatar(radius: 20, backgroundColor: isActive ? AppColors.successLight : AppColors.warningLight,
                child: Text((r['name'] as String).substring(0, 1), style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: isActive ? AppColors.success : AppColors.warning))),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(r['name'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                Text(r['date'] as String, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textTertiary)),
              ])),
              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.successLight : AppColors.warningLight, borderRadius: BorderRadius.circular(12)),
                child: Text(isActive ? 'Active' : 'Pending', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600,
                  color: isActive ? AppColors.success : AppColors.warning))),
              if (isActive) ...[
                const SizedBox(width: 8),
                Text('+${r['coins']}', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.warning)),
              ],
            ]));
        },
      ),
    );
  }
}
