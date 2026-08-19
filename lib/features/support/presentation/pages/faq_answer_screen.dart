import 'package:flutter/material.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/custom_app_bar.dart';

class FaqAnswerScreen extends StatefulWidget {
  final String question;
  final String answer;

  const FaqAnswerScreen({
    super.key,
    required this.question,
    required this.answer,
  });

  @override
  State<FaqAnswerScreen> createState() => _FaqAnswerScreenState();
}

class _FaqAnswerScreenState extends State<FaqAnswerScreen> {
  // null = not answered, true = yes, false = no
  bool? _helpful;

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: CustomAppBar(title: l.faq_answer_title),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
            20, 20, 20, 40 + MediaQuery.of(context).padding.bottom),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Question card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.splashBg,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.help_rounded,
                    color: AppColors.primary,
                    size: 22,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      widget.question,
                      textAlign: TextAlign.start,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Answer card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                widget.answer,
                textAlign: TextAlign.start,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 14,
                  color: AppColors.textColor,
                  height: 1.8,
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Helpful feedback
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    l.faq_helpful,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _helpful == null
                      ? Row(
                          children: [
                            Expanded(
                              child: _FeedbackButton(
                                label: l.common_yes,
                                icon: Icons.thumb_up_outlined,
                                color: AppColors.success,
                                onTap: () => setState(() => _helpful = true),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _FeedbackButton(
                                label: l.common_no,
                                icon: Icons.thumb_down_outlined,
                                color: AppColors.secondary,
                                onTap: () => setState(() => _helpful = false),
                              ),
                            ),
                          ],
                        )
                      : _FeedbackThanks(helpful: _helpful!),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Feedback Button ───────────────────────────────────────────────────────────

class _FeedbackButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _FeedbackButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 14,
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

// ── Thanks message ────────────────────────────────────────────────────────────

class _FeedbackThanks extends StatelessWidget {
  final bool helpful;
  const _FeedbackThanks({required this.helpful});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final color = helpful ? AppColors.success : AppColors.secondary;
    final icon = helpful ? Icons.check_circle_outline_rounded : Icons.sentiment_neutral_rounded;
    final text = helpful ? l.faq_helpful_yes_response : l.faq_helpful_no_response;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}
