import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class NotificationCenterScreen extends StatelessWidget {
  const NotificationCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final unreadCount = MockData.notifications.where((n) => n['read'] == false).length;
    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
        actions: [
          if (unreadCount > 0)
            TextButton(onPressed: () {}, child: Text('Mark all read', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600))),
        ],
      ),
      body: Column(
        children: [
          // Unread badge
          if (unreadCount > 0)
            Container(
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 4), padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(10)),
              child: Row(children: [
                const Icon(Icons.notifications_active, color: AppColors.primary, size: 18),
                const SizedBox(width: 8),
                Text('$unreadCount new notifications', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary)),
              ]),
            ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16), itemCount: MockData.notifications.length,
              itemBuilder: (context, index) {
                final n = MockData.notifications[index];
                final isUnread = n['read'] == false;
                return Container(
                  margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isUnread ? AppColors.primarySurface.withValues(alpha: 0.5) : AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isUnread ? AppColors.primary.withValues(alpha: 0.3) : AppColors.border),
                  ),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(width: 40, height: 40,
                      decoration: BoxDecoration(color: _typeColor(n['type'] as String).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                      child: Icon(_typeIcon(n['type'] as String), color: _typeColor(n['type'] as String), size: 20)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Expanded(child: Text(n['title'] as String, style: GoogleFonts.inter(
                          fontSize: 14, fontWeight: isUnread ? FontWeight.w700 : FontWeight.w600, color: AppColors.textPrimary))),
                        if (isUnread) Container(width: 8, height: 8,
                          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle)),
                      ]),
                      const SizedBox(height: 4),
                      Text(n['body'] as String, style: GoogleFonts.inter(fontSize: 13, color: AppColors.textSecondary, height: 1.3)),
                      const SizedBox(height: 6),
                      Text(n['time'] as String, style: GoogleFonts.inter(fontSize: 11, color: AppColors.textTertiary)),
                    ])),
                  ]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  IconData _typeIcon(String type) {
    switch (type) { case 'test': return Icons.assignment; case 'streak': return Icons.local_fire_department;
      case 'goal': return Icons.flag; case 'content': return Icons.play_circle; case 'analytics': return Icons.insights;
      case 'rank': return Icons.trending_up; case 'referral': return Icons.card_giftcard; default: return Icons.notifications; }
  }

  Color _typeColor(String type) {
    switch (type) { case 'test': return AppColors.primary; case 'streak': return AppColors.error;
      case 'goal': return AppColors.warning; case 'content': return AppColors.biology; case 'analytics': return AppColors.chemistry;
      case 'rank': return AppColors.success; case 'referral': return AppColors.accent; default: return AppColors.textSecondary; }
  }
}
