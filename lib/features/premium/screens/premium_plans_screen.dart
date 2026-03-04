import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class PremiumPlansScreen extends StatelessWidget {
  const PremiumPlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Premium Plans', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(16)),
              child: Column(children: [
                const Icon(Icons.workspace_premium, color: Colors.white, size: 48),
                const SizedBox(height: 12),
                Text('Unlock Full Access', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 8),
                Text('Get unlimited access to all mock tests, study materials, video lectures, and advanced analytics.',
                  textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: 14, color: Colors.white.withValues(alpha: 0.85), height: 1.4)),
              ]),
            ),
            const SizedBox(height: 24),
            ...MockData.premiumPlans.map((plan) => _PlanCard(
              name: plan['name'] as String, price: plan['price'] as String, period: plan['period'] as String,
              features: (plan['features'] as List).cast<String>(), popular: plan['popular'] as bool, savings: plan['savings'] as String?,
              onTap: () => context.push('/payment-checkout'),
            )),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.successLight, borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                const Icon(Icons.verified, color: AppColors.success, size: 24),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Money Back Guarantee', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.success)),
                  Text('7-day refund policy, no questions asked', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
                ])),
              ]),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String name, price, period; final List<String> features; final bool popular; final String? savings; final VoidCallback onTap;
  const _PlanCard({required this.name, required this.price, required this.period, required this.features, required this.popular, this.savings, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface, borderRadius: BorderRadius.circular(12),
        border: Border.all(color: popular ? AppColors.primary : AppColors.border, width: popular ? 2 : 1),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(name, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
          const Spacer(),
          if (popular) Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
            child: Text('Most Popular', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white))),
          if (savings != null && !popular) Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: AppColors.successLight, borderRadius: BorderRadius.circular(12)),
            child: Text(savings!, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.success))),
        ]),
        const SizedBox(height: 10),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(price, style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.primary)),
          Text(period, style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary)),
        ]),
        const SizedBox(height: 14),
        ...features.map((f) => Padding(padding: const EdgeInsets.only(bottom: 6),
          child: Row(children: [
            const Icon(Icons.check_circle, color: AppColors.success, size: 18),
            const SizedBox(width: 8),
            Text(f, style: GoogleFonts.inter(fontSize: 13, color: AppColors.textPrimary)),
          ]))),
        const SizedBox(height: 14),
        SizedBox(width: double.infinity, height: 46,
          child: popular
            ? ElevatedButton(onPressed: onTap, child: const Text('Choose Plan'))
            : OutlinedButton(onPressed: onTap, child: const Text('Choose Plan'))),
      ]),
    );
  }
}
