import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/theme/app_colors.dart';

class PeerComparisonScreen extends StatelessWidget {
  const PeerComparisonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Peer Comparison', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  Text('Your Percentile', style: GoogleFonts.inter(fontSize: 14, color: Colors.white.withValues(alpha: 0.8))),
                  const SizedBox(height: 4),
                  Text('95.4th', style: GoogleFonts.inter(fontSize: 36, fontWeight: FontWeight.w700, color: Colors.white)),
                  Text('Better than 95.4% of students', style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.8))),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Text('Score Distribution', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 16),
            Container(
              height: 200, padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
              child: BarChart(BarChartData(
                barGroups: [
                  _bar(0, 5, AppColors.border), _bar(1, 12, AppColors.border), _bar(2, 25, AppColors.border),
                  _bar(3, 35, AppColors.primary), _bar(4, 18, AppColors.border), _bar(5, 5, AppColors.border),
                ],
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 30,
                    getTitlesWidget: (v, m) => Text(['<300', '300-400', '400-500', '500-600', '600-700', '700+'][v.toInt().clamp(0, 5)],
                      style: GoogleFonts.inter(fontSize: 8, color: AppColors.textTertiary)))),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),
              )),
            ),
            const SizedBox(height: 24),

            Text('Subject Comparison', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            _CompRow(subject: 'Biology', you: 82, avg: 68, top: 95, color: AppColors.biology),
            _CompRow(subject: 'Chemistry', you: 75, avg: 62, top: 92, color: AppColors.chemistry),
            _CompRow(subject: 'Physics', you: 68, avg: 55, top: 88, color: AppColors.physics),

            const SizedBox(height: 24),
            Text('Strengths & Weaknesses', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            _InsightCard(icon: Icons.trending_up, title: 'Strongest Topic', value: 'Cell Biology (92%)', color: AppColors.success),
            _InsightCard(icon: Icons.trending_down, title: 'Needs Improvement', value: 'Modern Physics (45%)', color: AppColors.error),
            _InsightCard(icon: Icons.speed, title: 'Fastest Subject', value: 'Biology (0.8 min/Q)', color: AppColors.info),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _bar(int x, double y, Color color) =>
    BarChartGroupData(x: x, barRods: [BarChartRodData(toY: y, color: color, width: 24, borderRadius: const BorderRadius.vertical(top: Radius.circular(6)))]);
}

class _CompRow extends StatelessWidget {
  final String subject; final int you, avg, top; final Color color;
  const _CompRow({required this.subject, required this.you, required this.avg, required this.top, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(subject, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
          const SizedBox(height: 10),
          Row(children: [
            _ScorePill('You', '$you%', color),
            const SizedBox(width: 8),
            _ScorePill('Average', '$avg%', AppColors.textTertiary),
            const SizedBox(width: 8),
            _ScorePill('Top 10%', '$top%', AppColors.warning),
          ]),
        ],
      ),
    );
  }
}

class _ScorePill extends StatelessWidget {
  final String label, value; final Color color;
  const _ScorePill(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(8)),
        child: Column(children: [
          Text(value, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: color)),
          Text(label, style: GoogleFonts.inter(fontSize: 10, color: AppColors.textSecondary)),
        ]),
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  final IconData icon; final String title, value; final Color color;
  const _InsightCard({required this.icon, required this.title, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Icon(icon, color: color, size: 24), const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
          Text(value, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        ])),
      ]),
    );
  }
}
