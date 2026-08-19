import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import '../cubit/quiz_cubit.dart';
import '../cubit/quiz_state.dart';
import 'quiz_review_screen.dart';

class QuizResultScreen extends StatelessWidget {
  final QuizResult result;
  const QuizResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final attempt = result.attempt;
    final passed = attempt.isPassed;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: passed ? AppColors.success : AppColors.error,
        foregroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          l.quiz_result_title,
          style: const TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
            24, 32, 24, 24 + MediaQuery.of(context).padding.bottom),
        child: Column(
          children: [
            // Trophy / failure icon
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: passed
                    ? AppColors.success.withValues(alpha: 0.12)
                    : AppColors.error.withValues(alpha: 0.10),
                shape: BoxShape.circle,
              ),
              child: Icon(
                passed ? Icons.emoji_events_rounded : Icons.sentiment_dissatisfied_rounded,
                size: 56,
                color: passed ? AppColors.success : AppColors.error,
              ),
            ),
            const SizedBox(height: 20),

            // Score percentage
            Text(
              '${attempt.score}%',
              style: TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 52,
                fontWeight: FontWeight.w900,
                color: passed ? AppColors.success : AppColors.error,
                height: 1,
              ),
            ),
            const SizedBox(height: 10),

            // Passed / failed message
            Text(
              passed ? l.quiz_result_passed : l.quiz_result_failed,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textColor,
              ),
            ),
            const SizedBox(height: 32),

            // Stats row
            Row(
              children: [
                _StatCard(
                  icon: Icons.check_circle_rounded,
                  color: AppColors.success,
                  label: l.quiz_result_correct_count(
                      '${attempt.correctAnswers}'),
                ),
                const SizedBox(width: 12),
                _StatCard(
                  icon: Icons.cancel_rounded,
                  color: AppColors.error,
                  label: l.quiz_result_wrong_count('${attempt.wrongAnswers}'),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Points summary
            _PointsCard(attempt: attempt),
            const SizedBox(height: 36),

            // Review button
            SizedBox(
              width: double.infinity,
              height: 54,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: context.read<QuizCubit>(),
                        child: QuizReviewScreen(result: result),
                      ),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.primary, width: 1.5),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                icon: const Icon(Icons.rate_review_rounded,
                    color: AppColors.primary),
                label: Text(
                  l.quiz_review_button,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Back to course button
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: () {
                  // pop all quiz screens back to course details
                  int count = 0;
                  Navigator.of(context).popUntil((_) => count++ >= 3);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: passed ? AppColors.success : AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                child: Text(
                  l.quiz_back_to_course,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  const _StatCard(
      {required this.icon, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.25)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PointsCard extends StatelessWidget {
  final dynamic attempt;
  const _PointsCard({required this.attempt});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.strokeColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.stars_rounded, color: AppColors.secondary, size: 22),
          const SizedBox(width: 8),
          Text(
            '${attempt.earnedPoints} / ${attempt.totalPoints}',
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textColor,
            ),
          ),
        ],
      ),
    );
  }
}
