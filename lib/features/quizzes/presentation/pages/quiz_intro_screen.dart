import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import '../cubit/quiz_cubit.dart';
import '../cubit/quiz_state.dart';
import 'quiz_screen.dart';

class QuizIntroScreen extends StatelessWidget {
  final String quizId;
  final String contextTitle;

  const QuizIntroScreen({
    super.key,
    required this.quizId,
    required this.contextTitle,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => QuizCubit(ApiService())..loadMeta(quizId),
      child: _QuizIntroView(contextTitle: contextTitle),
    );
  }
}

class _QuizIntroView extends StatelessWidget {
  final String contextTitle;
  const _QuizIntroView({required this.contextTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.textColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.reply_rounded),
            onPressed: () {}, // share placeholder
          ),
        ],
      ),
      body: BlocBuilder<QuizCubit, QuizState>(
        builder: (context, state) {
          if (state is QuizLoadingMeta) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }
          if (state is QuizError) {
            return _ErrorView(
              message: state.message,
              onRetry: () => context.read<QuizCubit>().loadMeta(''),
            );
          }
          if (state is QuizMetaLoaded) {
            return _IntroBody(quiz: state.quiz, contextTitle: contextTitle);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

// ── Main body ──────────────────────────────────────────────────────────────────

class _IntroBody extends StatelessWidget {
  final dynamic quiz;
  final String contextTitle;
  const _IntroBody({required this.quiz, required this.contextTitle});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final bottom = MediaQuery.of(context).padding.bottom;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 8),

                // ── Title + subtitle ──────────────────────────────────────
                Text(
                  quiz.title ?? contextTitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textColor,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  contextTitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 14,
                    color: AppColors.descriptionColor,
                  ),
                ),
                const SizedBox(height: 28),

                // ── Stats row ────────────────────────────────────────────
                Row(
                  children: [
                    _StatCard(
                      iconColor: AppColors.secondary,
                      icon: Icons.quiz_rounded,
                      label: 'عدد الأسئلة',
                      value: '${quiz.questionCount} سؤال',
                    ),
                    const SizedBox(width: 14),
                    _StatCard(
                      iconColor: AppColors.primary,
                      icon: Icons.timer_rounded,
                      label: 'الوقت المحدد',
                      value: quiz.hasTimeLimit
                          ? l.quiz_time_limit_minutes('${quiz.timeLimit}')
                          : l.quiz_no_time_limit,
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // ── Rules card ───────────────────────────────────────────
                const _RulesCard(),
                const SizedBox(height: 20),

                // ── Disclaimer ───────────────────────────────────────────
                Text(
                  l.quiz_rules_disclaimer,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 12,
                    height: 1.6,
                    color: AppColors.descriptionColor,
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),

        // ── Sticky start button ──────────────────────────────────────────
        Container(
          color: AppColors.white,
          padding: EdgeInsets.fromLTRB(24, 12, 24, 16 + bottom),
          child: SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                final cubit = context.read<QuizCubit>();
                cubit.startQuiz();
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: cubit,
                      child: const QuizScreen(),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                l.quiz_start,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Stat card ──────────────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final Color iconColor;
  final IconData icon;
  final String label;
  final String value;

  const _StatCard({
    required this.iconColor,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE8E8F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 26),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 12,
                color: AppColors.descriptionColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Rules card ─────────────────────────────────────────────────────────────────

class _RulesCard extends StatelessWidget {
  const _RulesCard();

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final rules = [l.quiz_rule_1, l.quiz_rule_2, l.quiz_rule_3, l.quiz_rule_4];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.splashBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Icon(Icons.push_pin_rounded, size: 20, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                l.quiz_rules_title,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...List.generate(rules.length, (i) => _RuleRow(index: i, text: rules[i])),
        ],
      ),
    );
  }
}

class _RuleRow extends StatelessWidget {
  final int index;
  final String text;
  const _RuleRow({required this.index, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              '${index + 1}',
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 13,
                height: 1.6,
                color: AppColors.textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Error view ─────────────────────────────────────────────────────────────────

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded,
                size: 56, color: AppColors.descriptionColor),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 14,
                height: 1.6,
                color: AppColors.descriptionColor,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                S.of(context).common_retry,
                style: const TextStyle(fontFamily: AppConstants.fontFamily),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
