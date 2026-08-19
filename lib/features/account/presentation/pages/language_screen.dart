import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/cubits/localization/localization_cubit.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/custom_app_bar.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: l.menu_language,
        actions: [
          IconButton(
            icon: const Icon(Icons.ios_share_rounded,
                color: AppColors.textColor, size: 20),
            onPressed: () {},
          ),
        ],
      ),
      body: BlocBuilder<LocalizationCubit, Locale>(
        builder: (context, locale) {
          final cubit = context.read<LocalizationCubit>();
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
                20, 8, 20, 32 + MediaQuery.of(context).padding.bottom),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: List.generate(
                  LocalizationCubit.supportedLanguages.length,
                  (i) {
                    final lang = LocalizationCubit.supportedLanguages[i];
                    final isSelected = lang.code == locale.languageCode;
                    final isLast =
                        i == LocalizationCubit.supportedLanguages.length - 1;
                    return Column(
                      children: [
                        _LangRow(
                          lang: lang,
                          isSelected: isSelected,
                          onTap: () {
                            HapticFeedback.selectionClick();
                            cubit.changeLanguage(lang.code);
                          },
                        ),
                        if (!isLast)
                          const Divider(
                            height: 1,
                            thickness: 0.5,
                            indent: 20,
                            endIndent: 20,
                            color: AppColors.strokeColor,
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _LangRow extends StatelessWidget {
  final AppLanguage lang;
  final bool isSelected;
  final VoidCallback onTap;

  const _LangRow({
    required this.lang,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Row(
          children: [
            // Radio indicator
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppColors.primary : Colors.transparent,
                border: Border.all(
                  color:
                      isSelected ? AppColors.primary : AppColors.strokeColor,
                  width: isSelected ? 0 : 1.5,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check_rounded,
                      color: Colors.white, size: 14)
                  : null,
            ),
            const SizedBox(width: 16),
            // Language name
            Expanded(
              child: Text(
                lang.nativeName,
                style: TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 15,
                  fontWeight:
                      isSelected ? FontWeight.w700 : FontWeight.w500,
                  color:
                      isSelected ? AppColors.primary : AppColors.textColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
