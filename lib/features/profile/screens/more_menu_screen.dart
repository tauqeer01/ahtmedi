import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/theme_provider.dart';

class MoreMenuScreen extends StatelessWidget {
  const MoreMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('More', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search
            TextField(decoration: InputDecoration(hintText: 'Search features...', prefixIcon: const Icon(Icons.search, color: AppColors.textTertiary),
              filled: true, fillColor: AppColors.surfaceVariant, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
            const SizedBox(height: 20),

            // Dark Mode Toggle
            Container(
              margin: const EdgeInsets.only(bottom: 16), padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: themeProvider.isDarkMode
                  ? const LinearGradient(colors: [Color(0xFF1E293B), Color(0xFF334155)])
                  : AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                Icon(themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode, color: Colors.white, size: 24),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(themeProvider.isDarkMode ? 'Dark Mode' : 'Light Mode',
                    style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
                  Text(themeProvider.isDarkMode ? 'Easy on the eyes at night' : 'Switch to dark theme',
                    style: GoogleFonts.inter(fontSize: 12, color: Colors.white.withValues(alpha: 0.8))),
                ])),
                Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (_) => themeProvider.toggleTheme(),
                  activeThumbColor: Colors.white,
                  activeTrackColor: Colors.white.withValues(alpha: 0.3),
                ),
              ]),
            ),

            _SectionTitle('Study Tools'),
            _MenuTile(icon: Icons.quiz, label: 'Mock Tests', subtitle: 'Full-length practice tests', color: AppColors.primary, onTap: () => context.push('/tests')),
            _MenuTile(icon: Icons.history_edu, label: 'Previous Year Questions', subtitle: 'Practice with PYQs', color: AppColors.error, onTap: () => context.push('/previous-year-questions')),
            _MenuTile(icon: Icons.school, label: 'Practice Mode', subtitle: 'Chapter-wise practice', color: AppColors.success, onTap: () => context.push('/practice-mode')),
            _MenuTile(icon: Icons.bookmark, label: 'Bookmarked Questions', subtitle: 'Your saved questions', color: AppColors.warning, onTap: () => context.push('/bookmarks')),
            _MenuTile(icon: Icons.library_books, label: 'Study Library', subtitle: 'Notes & video lectures', color: AppColors.biology, onTap: () => context.push('/library')),
            _MenuTile(icon: Icons.calendar_today, label: 'Study Planner', subtitle: 'Plan your schedule', color: AppColors.warning, onTap: () => context.push('/planner')),
            _MenuTile(icon: Icons.flag, label: 'Daily Goals', subtitle: 'Track daily tasks', color: AppColors.success, onTap: () => context.push('/daily-goals')),
            const SizedBox(height: 16),
            _SectionTitle('Analytics'),
            _MenuTile(icon: Icons.insights, label: 'Performance', subtitle: 'Detailed analytics', color: AppColors.info, onTap: () => context.push('/performance')),
            _MenuTile(icon: Icons.compare_arrows, label: 'Peer Comparison', subtitle: 'Compare with peers', color: AppColors.chemistry, onTap: () => context.push('/peer-comparison')),
            _MenuTile(icon: Icons.leaderboard, label: 'Leaderboard', subtitle: 'National rankings', color: AppColors.physics, onTap: () => context.push('/leaderboard')),
            _MenuTile(icon: Icons.history, label: 'Activity Center', subtitle: 'Recent activity log', color: AppColors.accent, onTap: () => context.push('/activity-center')),
            const SizedBox(height: 16),
            _SectionTitle('Account'),
            _MenuTile(icon: Icons.workspace_premium, label: 'Premium Plans', subtitle: 'Upgrade for full access', color: AppColors.warning, onTap: () => context.push('/premium-plans')),
            _MenuTile(icon: Icons.card_giftcard, label: 'Refer & Earn', subtitle: 'Invite friends', color: AppColors.success, onTap: () => context.push('/referral')),
            _MenuTile(icon: Icons.download_rounded, label: 'Downloads', subtitle: 'Offline materials', color: AppColors.textSecondary, onTap: () => context.push('/downloads')),
            _MenuTile(icon: Icons.help_outline, label: 'Doubt Resolution', subtitle: 'Get your doubts cleared', color: AppColors.error, onTap: () => context.push('/doubt-resolution')),
            const SizedBox(height: 16),
            _SectionTitle('Settings'),
            _MenuTile(icon: Icons.notifications_outlined, label: 'Notifications', subtitle: 'Manage alerts', color: AppColors.textSecondary, onTap: () => context.push('/notifications')),
            _MenuTile(icon: Icons.security, label: 'Privacy & Security', subtitle: 'Account security', color: AppColors.textSecondary, onTap: () {}),
            _MenuTile(icon: Icons.info_outline, label: 'About', subtitle: 'App info & terms', color: AppColors.textSecondary, onTap: () {}),
            const SizedBox(height: 16),
            SizedBox(width: double.infinity, height: 52,
              child: OutlinedButton.icon(
                onPressed: () => context.go('/login'),
                icon: const Icon(Icons.logout, color: AppColors.error),
                label: Text('Logout', style: GoogleFonts.inter(color: AppColors.error, fontWeight: FontWeight.w600)),
                style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.error)),
              )),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);
  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.only(bottom: 10),
      child: Text(title, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)));
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon; final String label, subtitle; final Color color; final VoidCallback onTap;
  const _MenuTile({required this.icon, required this.label, required this.subtitle, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
        child: Row(children: [
          Container(width: 40, height: 40,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 20)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
            Text(subtitle, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
          ])),
          const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textTertiary),
        ]),
      ));
  }
}
