import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('National Leaderboard', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: Column(
        children: [
          // Top 3 podium
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _PodiumItem(rank: 2, name: MockData.leaderboard[1]['name'] as String, score: MockData.leaderboard[1]['score'] as int, height: 80),
                _PodiumItem(rank: 1, name: MockData.leaderboard[0]['name'] as String, score: MockData.leaderboard[0]['score'] as int, height: 100, isFirst: true),
                _PodiumItem(rank: 3, name: MockData.leaderboard[2]['name'] as String, score: MockData.leaderboard[2]['score'] as int, height: 64),
              ],
            ),
          ),

          // Current user position
          Container(
            margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.primary.withValues(alpha: 0.3))),
            child: Row(children: [
              Container(width: 36, height: 36,
                decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                child: Center(child: Text('342', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)))),
              const SizedBox(width: 12),
              const CircleAvatar(radius: 18, backgroundColor: AppColors.primary, child: Text('A', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700))),
              const SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('You', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.primary)),
                Text('Alex Johnson', style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
              ])),
              Text('520', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.primary)),
            ]),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: MockData.leaderboard.length - 3,
              itemBuilder: (context, index) {
                final entry = MockData.leaderboard[index + 3];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                  child: Row(children: [
                    SizedBox(width: 28, child: Text('${entry['rank']}', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textSecondary))),
                    CircleAvatar(radius: 18, backgroundColor: AppColors.primarySurface,
                      child: Text(entry['avatar'] as String, style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: AppColors.primary, fontSize: 14))),
                    const SizedBox(width: 10),
                    Expanded(child: Text(entry['name'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textPrimary))),
                    Text('${entry['score']}', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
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

class _PodiumItem extends StatelessWidget {
  final int rank, score; final String name; final double height; final bool isFirst;
  const _PodiumItem({required this.rank, required this.name, required this.score, required this.height, this.isFirst = false});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      if (isFirst) const Icon(Icons.emoji_events, color: Colors.amber, size: 28),
      if (isFirst) const SizedBox(height: 4),
      CircleAvatar(radius: isFirst ? 28 : 22, backgroundColor: Colors.white.withValues(alpha: 0.2),
        child: Text(name.substring(0, 1), style: GoogleFonts.inter(fontSize: isFirst ? 20 : 16, fontWeight: FontWeight.w700, color: Colors.white))),
      const SizedBox(height: 6),
      Text(name.split(' ').first, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
      Text('$score', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
      const SizedBox(height: 6),
      Container(width: 64, height: height,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
        ),
        child: Center(child: Text('#$rank', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)))),
    ]);
  }
}
