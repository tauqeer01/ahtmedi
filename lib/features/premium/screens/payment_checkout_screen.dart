import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

class PaymentCheckoutScreen extends StatelessWidget {
  const PaymentCheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Payment', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(12)),
            child: Row(children: [
              const Icon(Icons.workspace_premium, color: AppColors.primary, size: 28),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Quarterly Plan', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.primary)),
                Text('3 months access', style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary)),
              ])),
              Text('₹1,299', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary)),
            ])),
          const SizedBox(height: 24),
          Text('Payment Method', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          const SizedBox(height: 12),
          _PaymentOption(icon: Icons.credit_card, label: 'Credit/Debit Card', selected: true),
          _PaymentOption(icon: Icons.account_balance, label: 'Net Banking', selected: false),
          _PaymentOption(icon: Icons.phone_android, label: 'UPI', selected: false),
          _PaymentOption(icon: Icons.wallet, label: 'Wallet', selected: false),
          const SizedBox(height: 24),
          Text('Card Details', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(hintText: 'Card Number', prefixIcon: Icon(Icons.credit_card, color: AppColors.textTertiary))),
          const SizedBox(height: 12),
          Row(children: [
            const Expanded(child: TextField(decoration: InputDecoration(hintText: 'MM/YY'))),
            const SizedBox(width: 12),
            const Expanded(child: TextField(decoration: InputDecoration(hintText: 'CVV'))),
          ]),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(hintText: 'Cardholder Name', prefixIcon: Icon(Icons.person_outline, color: AppColors.textTertiary))),
          const SizedBox(height: 12),
          Container(padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.infoLight, borderRadius: BorderRadius.circular(8)),
            child: Row(children: [
              const Icon(Icons.lock, color: AppColors.info, size: 18),
              const SizedBox(width: 8),
              Expanded(child: Text('Your payment info is secured with 256-bit encryption', style: GoogleFonts.inter(fontSize: 12, color: AppColors.info))),
            ])),
          const SizedBox(height: 24),
          SizedBox(width: double.infinity, height: 52,
            child: ElevatedButton(onPressed: () => context.push('/subscription-success'), child: const Text('Pay ₹1,299'))),
        ]),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final IconData icon; final String label; final bool selected;
  const _PaymentOption({required this.icon, required this.label, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: selected ? AppColors.primarySurface : AppColors.surface, borderRadius: BorderRadius.circular(12),
        border: Border.all(color: selected ? AppColors.primary : AppColors.border, width: selected ? 2 : 1)),
      child: Row(children: [
        Icon(icon, color: selected ? AppColors.primary : AppColors.textSecondary, size: 22),
        const SizedBox(width: 12),
        Text(label, style: GoogleFonts.inter(fontSize: 14, fontWeight: selected ? FontWeight.w600 : FontWeight.w500, color: selected ? AppColors.primary : AppColors.textPrimary)),
        const Spacer(),
        if (selected) const Icon(Icons.check_circle, color: AppColors.primary, size: 20),
      ]));
  }
}
