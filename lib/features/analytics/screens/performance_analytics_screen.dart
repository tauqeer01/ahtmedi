import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class PerformanceAnalyticsScreen extends StatelessWidget {
  const PerformanceAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Performance Analytics', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall score card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(16)),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Overall Score', style: GoogleFonts.inter(fontSize: 14, color: Colors.white.withValues(alpha: 0.8))),
                        const SizedBox(height: 4),
                        Text('520/720', style: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w700, color: Colors.white)),
                        const SizedBox(height: 4),
                        Text('Top 5% among all students', style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.8))),
                      ],
                    ),
                  ),
                  Container(
                    width: 60, height: 60,
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                    child: Center(child: Text('95%', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white))),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Score Trend
            Text('Score Trend', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 16),
            Container(
              height: 200,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true, drawVerticalLine: false, horizontalInterval: 200,
                    getDrawingHorizontalLine: (value) => FlLine(color: AppColors.border, strokeWidth: 1)),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 30,
                      getTitlesWidget: (value, meta) => Text(['T1', 'T2', 'T3', 'T4', 'T5'][value.toInt().clamp(0, 4)],
                        style: GoogleFonts.inter(fontSize: 11, color: AppColors.textTertiary)))),
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40,
                      getTitlesWidget: (value, meta) => Text('${value.toInt()}', style: GoogleFonts.inter(fontSize: 10, color: AppColors.textTertiary)))),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  minX: 0, maxX: 4, minY: 300, maxY: 600,
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [FlSpot(0, 450), FlSpot(1, 480), FlSpot(2, 460), FlSpot(3, 500), FlSpot(4, 520)],
                      isCurved: true, color: AppColors.primary, barWidth: 3,
                      dotData: FlDotData(show: true, getDotPainter: (spot, percent, barData, index) =>
                        FlDotCirclePainter(radius: 4, color: AppColors.primary, strokeWidth: 2, strokeColor: Colors.white)),
                      belowBarData: BarAreaData(show: true, color: AppColors.primary.withValues(alpha: 0.1)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Subject Performance
            Text('Subject Performance', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            _SubjectPerf(subject: 'Biology', score: 82, color: AppColors.biology),
            _SubjectPerf(subject: 'Chemistry', score: 75, color: AppColors.chemistry),
            _SubjectPerf(subject: 'Physics', score: 68, color: AppColors.physics),

            const SizedBox(height: 24),

            // Time Analysis
            Text('Time Analysis', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
              child: Column(
                children: [
                  _TimeStat(label: 'Avg. Time per Question', value: '1.2 min', icon: Icons.schedule),
                  const Divider(height: 24),
                  _TimeStat(label: 'Total Study Time', value: '256.5 hrs', icon: Icons.hourglass_bottom),
                  const Divider(height: 24),
                  _TimeStat(label: 'Daily Average', value: '2.5 hrs', icon: Icons.today),
                ],
              ),
            ),

            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity, height: 52,
              child: OutlinedButton.icon(
                onPressed: () => context.push('/peer-comparison'),
                icon: const Icon(Icons.compare_arrows),
                label: const Text('Peer Comparison'),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _SubjectPerf extends StatelessWidget {
  final String subject; final int score; final Color color;
  const _SubjectPerf({required this.subject, required this.score, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: Row(
        children: [
          Container(width: 40, height: 40,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(subject == 'Biology' ? Icons.biotech : subject == 'Chemistry' ? Icons.science : Icons.bolt, color: color, size: 20)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(subject, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              const SizedBox(height: 6),
              ClipRRect(borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(value: score / 100, backgroundColor: color.withValues(alpha: 0.15), valueColor: AlwaysStoppedAnimation(color), minHeight: 6)),
            ]),
          ),
          const SizedBox(width: 12),
          Text('$score%', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: color)),
        ],
      ),
    );
  }
}

class _TimeStat extends StatelessWidget {
  final String label, value; final IconData icon;
  const _TimeStat({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(icon, color: AppColors.primary, size: 20),
      const SizedBox(width: 12),
      Expanded(child: Text(label, style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary))),
      Text(value, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
    ]);
  }
}
