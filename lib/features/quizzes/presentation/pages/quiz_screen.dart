import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/url_utils.dart';
import 'package:app/features/quizzes/data/models/question_model.dart';
import '../cubit/quiz_cubit.dart';
import '../cubit/quiz_state.dart';
import 'quiz_result_screen.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuizCubit, QuizState>(
      listenWhen: (_, curr) => curr is QuizResult || curr is QuizError,
      listener: (context, state) {
        if (state is QuizResult) {
          final cubit = context.read<QuizCubit>();
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: cubit,
                child: QuizResultScreen(result: state),
              ),
            ),
          );
        }
        if (state is QuizError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        if (state is QuizLoadingQuestions || state is QuizSubmitting) {
          return const Scaffold(
            backgroundColor: AppColors.background,
            body: Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }
        if (state is QuizInProgress) {
          return _QuizBody(state: state);
        }
        return const Scaffold(
          backgroundColor: AppColors.background,
          body: Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          ),
        );
      },
    );
  }
}

// ── Main quiz body ────────────────────────────────────────────────────────────

class _QuizBody extends StatelessWidget {
  final QuizInProgress state;
  const _QuizBody({required this.state});

  Future<bool> _confirmSubmit(BuildContext context) async {
    final l = S.of(context);
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          l.quiz_confirm_submit_title,
          style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontWeight: FontWeight.w700),
        ),
        content: Text(
          l.quiz_confirm_submit_body,
          style: const TextStyle(fontFamily: AppConstants.fontFamily),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              l.common_cancel,
              style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  color: AppColors.descriptionColor),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              l.quiz_submit,
              style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
    return result == true;
  }

  @override
  Widget build(BuildContext context) {
    final q = state.currentQuestion;
    final total = state.questions.length;
    final current = state.currentIndex + 1;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: _QuizAppBar(
          current: current,
          total: total,
          secondsLeft: state.secondsLeft,
          onClose: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          _ProgressBar(current: current, total: total),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _QuestionCard(question: q),
                  const SizedBox(height: 20),
                  if (q.isMentalMath)
                    _NumericAnswerField(
                      questionId: q.id,
                      value: state.numericFor(q.id),
                    )
                  else
                    ...q.answers.asMap().entries.map((e) => _AnswerOption(
                          index: e.key,
                          answer: e.value,
                          question: q,
                          isSelected:
                              state.answersFor(q.id).contains(e.value.id),
                        )),
                ],
              ),
            ),
          ),

          _BottomNav(
            state: state,
            onPrev: () => context.read<QuizCubit>().prevQuestion(),
            onNext: () => context.read<QuizCubit>().nextQuestion(),
            onSubmit: () async {
              final ok = await _confirmSubmit(context);
              if (ok && context.mounted) {
                context.read<QuizCubit>().submitQuiz();
              }
            },
          ),
        ],
      ),
    );
  }
}

// ── Custom AppBar ─────────────────────────────────────────────────────────────

class _QuizAppBar extends StatelessWidget {
  final int current;
  final int total;
  final int? secondsLeft;
  final VoidCallback onClose;

  const _QuizAppBar({
    required this.current,
    required this.total,
    required this.secondsLeft,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 64,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                // RIGHT in RTL (first child): timer chip or placeholder
                if (secondsLeft != null)
                  _TimerChip(secondsLeft: secondsLeft!)
                else
                  const SizedBox(width: 72),

                // CENTER: close button
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 22),
                  color: AppColors.textColor,
                  onPressed: onClose,
                ),
                const Spacer(),

                // LEFT in RTL (last child): question counter + label
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$current / $total',
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.descriptionColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'سؤال الاختبار',
                      style: TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Progress bar ──────────────────────────────────────────────────────────────

class _ProgressBar extends StatelessWidget {
  final int current;
  final int total;
  const _ProgressBar({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      value: current / total,
      minHeight: 5,
      backgroundColor: AppColors.fillColor,
      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
    );
  }
}

// ── Timer chip ────────────────────────────────────────────────────────────────

class _TimerChip extends StatelessWidget {
  final int secondsLeft;
  const _TimerChip({required this.secondsLeft});

  String _format(int secs) {
    final m = secs ~/ 60;
    final s = secs % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final isLow = secondsLeft <= 60;
    final chipColor = isLow ? AppColors.error : AppColors.secondary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: chipColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.access_time_rounded, size: 15, color: chipColor),
          const SizedBox(width: 5),
          Text(
            _format(secondsLeft),
            style: TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: chipColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Question card ─────────────────────────────────────────────────────────────

class _QuestionCard extends StatelessWidget {
  final QuestionModel question;
  const _QuestionCard({required this.question});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            question.text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              height: 1.6,
              color: AppColors.textColor,
            ),
          ),
          if (question.image != null) ...[
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                encodeUrl(question.image!),
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── Answer option ─────────────────────────────────────────────────────────────

class _AnswerOption extends StatelessWidget {
  final int index;
  final AnswerModel answer;
  final QuestionModel question;
  final bool isSelected;

  const _AnswerOption({
    required this.index,
    required this.answer,
    required this.question,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final label = question.labelFor(index);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () =>
            context.read<QuizCubit>().selectAnswer(question.id, answer.id),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.06)
                : AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.primary : const Color(0xFFE8E8F0),
              width: isSelected ? 1.5 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color:
                    Colors.black.withValues(alpha: isSelected ? 0.02 : 0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              // RIGHT in RTL (first child): circular letter badge
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.splashBg,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  label,
                  style: TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: isSelected ? Colors.white : AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // CENTER: answer text
              Expanded(
                child: Text(
                  answer.text,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 14,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.w400,
                    color:
                        isSelected ? AppColors.primary : AppColors.textColor,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // LEFT in RTL (last child): radio / check circle
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.strokeColor,
                    width: 2,
                  ),
                ),
                child: isSelected
                    ? const Icon(
                        Icons.check_rounded,
                        size: 14,
                        color: Colors.white,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Numeric answer field ──────────────────────────────────────────────────────

class _NumericAnswerField extends StatefulWidget {
  final String questionId;
  final String value;
  const _NumericAnswerField(
      {required this.questionId, required this.value});

  @override
  State<_NumericAnswerField> createState() => _NumericAnswerFieldState();
}

class _NumericAnswerFieldState extends State<_NumericAnswerField> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.value);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return TextField(
      controller: _ctrl,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
      ],
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontFamily: AppConstants.fontFamily,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: AppColors.textColor,
      ),
      decoration: InputDecoration(
        hintText: l.quiz_answer_placeholder,
        hintStyle: const TextStyle(
          fontFamily: AppConstants.fontFamily,
          fontSize: 15,
          color: AppColors.descriptionColor,
        ),
        filled: true,
        fillColor: AppColors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.strokeColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.strokeColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
              const BorderSide(color: AppColors.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 20),
      ),
      onChanged: (v) => context
          .read<QuizCubit>()
          .setNumericAnswer(widget.questionId, v),
    );
  }
}

// ── Bottom navigation ─────────────────────────────────────────────────────────

class _BottomNav extends StatelessWidget {
  final QuizInProgress state;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final VoidCallback onSubmit;

  const _BottomNav({
    required this.state,
    required this.onPrev,
    required this.onNext,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 12, 20, 12 + MediaQuery.of(context).padding.bottom),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          if (!state.isFirst)
            Expanded(
              child: OutlinedButton(
                onPressed: onPrev,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 52),
                  side: const BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: Text(
                  l.quiz_prev,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          if (!state.isFirst) const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: state.isLast ? onSubmit : onNext,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    state.isLast ? AppColors.success : AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                minimumSize: const Size(0, 52),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: Text(
                state.isLast ? l.quiz_submit : l.quiz_next,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
