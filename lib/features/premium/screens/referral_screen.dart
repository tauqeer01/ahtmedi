import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class ReferralScreen extends StatelessWidget {
  const ReferralScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ref = MockData.referralData;
    return Scaffold(
      appBar: AppBar(
        title: Text('Refer & Earn', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Container(padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(16)),
            child: Column(children: [
              const Icon(Icons.card_giftcard, color: Colors.white, size: 48),
              const SizedBox(height: 12),
              Text('Invite Friends & Earn Coins', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
              const SizedBox(height: 8),
              Text('Get 100 coins for each friend who signs up!', style: GoogleFonts.inter(fontSize: 14, color: Colors.white.withValues(alpha: 0.85))),
              const SizedBox(height: 20),
              Container(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(ref['code'] as String, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 2)),
                  const SizedBox(width: 12),
                  const Icon(Icons.copy, color: Colors.white, size: 20),
                ])),
            ])),
          const SizedBox(height: 20),
          Row(children: [
            _RefStat(value: '${ref['totalReferrals']}', label: 'Total', color: AppColors.primary),
            const SizedBox(width: 10),
            _RefStat(value: '${ref['successfulReferrals']}', label: 'Successful', color: AppColors.success),
            const SizedBox(width: 10),
            _RefStat(value: '${ref['coinsEarned']}', label: 'Coins', color: AppColors.warning),
          ]),
          const SizedBox(height: 20),
          SizedBox(width: double.infinity, height: 52,
            child: ElevatedButton.icon(
              onPressed: () {}, icon: const Icon(Icons.share), label: const Text('Share Referral Code'))),
          const SizedBox(height: 12),
          SizedBox(width: double.infinity, height: 52,
            child: OutlinedButton.icon(
              onPressed: () => context.push('/referral-tracking'),
              icon: const Icon(Icons.history), label: const Text('View Referral History'))),
          const SizedBox(height: 24),
        ]),
      ),
    );
  }
}

class _RefStat extends StatelessWidget {
  final String value, label; final Color color;
  const _RefStat({required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(child: Container(padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12)),
      child: Column(children: [
        Text(value, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: color)),
        Text(label, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
      ])));
  }
}
