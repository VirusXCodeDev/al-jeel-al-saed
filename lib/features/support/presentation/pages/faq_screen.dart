import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/custom_app_bar.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  List<_Faq> _buildFaqs(S l) => [
    _Faq(question: l.faq_q1, answer: l.faq_a1),
    _Faq(question: l.faq_q2, answer: l.faq_a2),
    _Faq(question: l.faq_q3, answer: l.faq_a3),
    _Faq(question: l.faq_q4, answer: l.faq_a4),
    _Faq(question: l.faq_q5, answer: l.faq_a5),
    _Faq(question: l.faq_q6, answer: l.faq_a6),
  ];

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final faqs = _buildFaqs(l);
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: CustomAppBar(title: l.faq_title),
      body: ListView.separated(
        padding: EdgeInsets.fromLTRB(
            20, 16, 20, 40 + MediaQuery.of(context).padding.bottom),
        itemCount: faqs.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, i) => _FaqTile(faq: faqs[i]),
      ),
    );
  }
}

// ── FAQ Tile ──────────────────────────────────────────────────────────────────

class _FaqTile extends StatelessWidget {
  final _Faq faq;
  const _FaqTile({required this.faq});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.push(
        AppRoutes.faqAnswer,
        extra: {'question': faq.question, 'answer': faq.answer},
      ),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.splashBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.help_outline_rounded,
                color: AppColors.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                faq.question,
                textAlign: TextAlign.start,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textColor,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.strokeColor,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Data ──────────────────────────────────────────────────────────────────────

class _Faq {
  final String question;
  final String answer;
  _Faq({required this.question, required this.answer});
}
