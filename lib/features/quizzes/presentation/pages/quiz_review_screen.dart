import 'package:flutter/material.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/url_utils.dart';
import 'package:app/features/quizzes/data/models/question_model.dart';
import '../cubit/quiz_state.dart';

class QuizReviewScreen extends StatelessWidget {
  final QuizResult result;
  const QuizReviewScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final questions = result.questions;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          l.quiz_review_title,
          style: const TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: EdgeInsets.fromLTRB(
            20, 20, 20, 20 + MediaQuery.of(context).padding.bottom),
        itemCount: questions.length,
        separatorBuilder: (_, _) => const SizedBox(height: 16),
        itemBuilder: (_, index) => _ReviewQuestionCard(
          index: index,
          question: questions[index],
          selectedAnswerIds:
              result.mcqAnswers[questions[index].id] ?? const [],
          numericAnswer: result.numericAnswers[questions[index].id],
        ),
      ),
    );
  }
}

class _ReviewQuestionCard extends StatefulWidget {
  final int index;
  final QuestionModel question;
  final List<String> selectedAnswerIds;
  final String? numericAnswer;

  const _ReviewQuestionCard({
    required this.index,
    required this.question,
    required this.selectedAnswerIds,
    this.numericAnswer,
  });

  @override
  State<_ReviewQuestionCard> createState() => _ReviewQuestionCardState();
}

class _ReviewQuestionCardState extends State<_ReviewQuestionCard> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    final q = widget.question;
    final isCorrect = q.isCorrect ?? false;
    final headerColor = isCorrect ? AppColors.success : AppColors.error;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: headerColor.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: headerColor.withValues(alpha: 0.07),
                borderRadius: _expanded
                    ? const BorderRadius.vertical(top: Radius.circular(16))
                    : BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: headerColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${widget.index + 1}',
                      style: TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: headerColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          q.text,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                            color: AppColors.textColor,
                          ),
                        ),
                        if (q.awardedPoints != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            '${q.awardedPoints} / ${q.points} نقطة',
                            style: TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 12,
                              color: headerColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    isCorrect
                        ? Icons.check_circle_rounded
                        : Icons.cancel_rounded,
                    color: headerColor,
                    size: 22,
                  ),
                ],
              ),
            ),
          ),

          // Answers (collapsible)
          if (_expanded) ...[
            if (q.image != null)
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    encodeUrl(q.image!),
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
                ),
              ),
            if (q.isMentalMath)
              _MentalMathRow(
                value: widget.numericAnswer ?? '—',
                isCorrect: isCorrect,
              )
            else
              ...q.answers.asMap().entries.map((e) => _ReviewAnswerRow(
                    index: e.key,
                    answer: e.value,
                    question: q,
                    isSelected:
                        widget.selectedAnswerIds.contains(e.value.id),
                  )),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _ReviewAnswerRow extends StatelessWidget {
  final int index;
  final AnswerModel answer;
  final QuestionModel question;
  final bool isSelected;

  const _ReviewAnswerRow({
    required this.index,
    required this.answer,
    required this.question,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final q = question;
    final isCorrect = q.isCorrect ?? false;

    Color bg;
    Color borderColor;
    Widget? trailingIcon;

    if (isSelected) {
      bg = isCorrect
          ? AppColors.success.withValues(alpha: 0.10)
          : AppColors.error.withValues(alpha: 0.10);
      borderColor = isCorrect ? AppColors.success : AppColors.error;
      trailingIcon = Icon(
        isCorrect ? Icons.check_rounded : Icons.close_rounded,
        color: isCorrect ? AppColors.success : AppColors.error,
        size: 18,
      );
    } else {
      bg = AppColors.fillColor.withValues(alpha: 0.5);
      borderColor = Colors.transparent;
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: AppColors.splashBg,
                borderRadius: BorderRadius.circular(6),
              ),
              alignment: Alignment.center,
              child: Text(
                q.labelFor(index),
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                answer.text,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 13,
                  color: isSelected
                      ? AppColors.textColor
                      : AppColors.descriptionColor,
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            if (trailingIcon != null) ...[
              const SizedBox(width: 8),
              trailingIcon,
            ],
          ],
        ),
      ),
    );
  }
}

class _MentalMathRow extends StatelessWidget {
  final String value;
  final bool isCorrect;
  const _MentalMathRow({required this.value, required this.isCorrect});

  @override
  Widget build(BuildContext context) {
    final color = isCorrect ? AppColors.success : AppColors.error;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded,
              color: color,
              size: 20,
            ),
            const SizedBox(width: 10),
            Text(
              value,
              style: TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
