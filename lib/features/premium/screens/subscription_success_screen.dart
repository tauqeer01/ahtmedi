import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

class SubscriptionSuccessScreen extends StatelessWidget {
  const SubscriptionSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Padding(padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Spacer(),
          Container(width: 120, height: 120,
            decoration: BoxDecoration(color: AppColors.successLight, shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: AppColors.success.withValues(alpha: 0.3), blurRadius: 24, spreadRadius: 4)]),
            child: const Icon(Icons.celebration_rounded, color: AppColors.success, size: 56)),
          const SizedBox(height: 32),
          Text('Subscription Activated!', style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          const SizedBox(height: 12),
          Text('Welcome to Premium! You now have full access to all features, mock tests, and study materials.',
            textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary, height: 1.5)),
          const SizedBox(height: 24),
          Container(padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(12)),
            child: Column(children: [
              _DetailRow('Plan', 'Quarterly'),
              const SizedBox(height: 8),
              _DetailRow('Amount', '₹1,299'),
              const SizedBox(height: 8),
              _DetailRow('Valid Until', 'June 3, 2026'),
              const SizedBox(height: 8),
              _DetailRow('Transaction ID', 'TXN-2026-0304'),
            ])),
          const Spacer(),
          SizedBox(width: double.infinity, height: 52,
            child: ElevatedButton(onPressed: () => context.go('/home'), child: const Text('Start Learning'))),
          const SizedBox(height: 16),
        ]))),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String a, b;
  const _DetailRow(this.a, this.b);
  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(a, style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary)),
      Text(b, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary)),
    ]);
  }
}
