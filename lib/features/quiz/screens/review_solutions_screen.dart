import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock_data.dart';

class ReviewSolutionsScreen extends StatefulWidget {
  final String testId;
  const ReviewSolutionsScreen({super.key, required this.testId});

  @override
  State<ReviewSolutionsScreen> createState() => _ReviewSolutionsScreenState();
}

class _ReviewSolutionsScreenState extends State<ReviewSolutionsScreen> {
  int _currentQuestion = 0;

  @override
  Widget build(BuildContext context) {
    final q = MockData.quizQuestions[_currentQuestion];
    final correctIndex = q['correct'] as int;
    // Simulate user answer (sometimes wrong)
    final userAnswer = _currentQuestion % 3 == 0 ? 0 : correctIndex;
    final isCorrect = userAnswer == correctIndex;

    return Scaffold(
      appBar: AppBar(
        title: Text('Review Solutions', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: Column(
        children: [
          // Progress
          LinearProgressIndicator(
            value: (_currentQuestion + 1) / MockData.quizQuestions.length,
            backgroundColor: AppColors.primarySurface,
            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
            minHeight: 4,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: isCorrect ? AppColors.successLight : AppColors.errorLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(isCorrect ? Icons.check_circle : Icons.cancel, size: 16, color: isCorrect ? AppColors.success : AppColors.error),
                        const SizedBox(width: 6),
                        Text(
                          isCorrect ? 'Correct' : 'Incorrect',
                          style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: isCorrect ? AppColors.success : AppColors.error),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Q${_currentQuestion + 1}: ${q['question']}',
                    style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.textPrimary, height: 1.5),
                  ),
                  const SizedBox(height: 20),
                  ...(q['options'] as List).asMap().entries.map((entry) {
                    final i = entry.key;
                    final option = entry.value as String;
                    final isCorrectOption = i == correctIndex;
                    final isUserAnswer = i == userAnswer;
                    Color bgColor = AppColors.surface;
                    Color borderColor = AppColors.border;
                    Color textColor = AppColors.textPrimary;

                    if (isCorrectOption) {
                      bgColor = AppColors.successLight;
                      borderColor = AppColors.success;
                      textColor = AppColors.success;
                    } else if (isUserAnswer && !isCorrect) {
                      bgColor = AppColors.errorLight;
                      borderColor = AppColors.error;
                      textColor = AppColors.error;
                    }

                    return Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: borderColor, width: (isCorrectOption || (isUserAnswer && !isCorrect)) ? 2 : 1),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: isCorrectOption
                                  ? AppColors.success
                                  : (isUserAnswer && !isCorrect)
                                      ? AppColors.error
                                      : AppColors.surfaceVariant,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: isCorrectOption
                                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                                  : (isUserAnswer && !isCorrect)
                                      ? const Icon(Icons.close, color: Colors.white, size: 18)
                                      : Text(
                                          String.fromCharCode(65 + i),
                                          style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
                                        ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(option, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w500, color: textColor)),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                  // Explanation
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.infoLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.lightbulb_outline, color: AppColors.info, size: 20),
                            const SizedBox(width: 8),
                            Text('Explanation', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.info)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          q['explanation'] as String,
                          style: GoogleFonts.inter(fontSize: 14, color: AppColors.textPrimary, height: 1.5),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Navigation
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, -2))],
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _currentQuestion > 0 ? () => setState(() => _currentQuestion--) : null,
                    child: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${_currentQuestion + 1}/${MockData.quizQuestions.length}',
                  style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _currentQuestion < MockData.quizQuestions.length - 1 ? () => setState(() => _currentQuestion++) : null,
                    child: const Text('Next'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
