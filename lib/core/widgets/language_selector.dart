import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/localization/localization_cubit.dart';
import '../localizations/generated/l10n.dart';
import '../theme/app_colors.dart';
import '../utils/app_constants.dart';

/// Opens the language picker bottom sheet from any context.
void showLanguagePicker(BuildContext context) {
  final cubit = context.read<LocalizationCubit>();
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => _LanguagePickerSheet(
      cubit: cubit,
      currentCode: cubit.state.languageCode,
    ),
  );
}

/// Drop-in widget that shows the current language and lets the user switch.
/// Reads and writes via [LocalizationCubit] — make sure it's in the widget tree.
class LanguageSelectorWidget extends StatelessWidget {
  const LanguageSelectorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocalizationCubit, Locale>(
      builder: (context, locale) {
        final cubit = context.read<LocalizationCubit>();
        final current = cubit.currentLanguage;

        return InkWell(
          onTap: () => _showPicker(context, cubit, locale.languageCode),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.splashBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(current.flag, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 8),
                Text(
                  current.nativeName,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.primary,
                  size: 18,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showPicker(
      BuildContext context, LocalizationCubit cubit, String currentCode) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _LanguagePickerSheet(
        cubit: cubit,
        currentCode: currentCode,
      ),
    );
  }
}

// ── Bottom Sheet ──────────────────────────────────────────────────────────────

class _LanguagePickerSheet extends StatelessWidget {
  final LocalizationCubit cubit;
  final String currentCode;

  const _LanguagePickerSheet({
    required this.cubit,
    required this.currentCode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.strokeColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              S.of(context).language_picker_title,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.textColor,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...LocalizationCubit.supportedLanguages.map(
            (lang) => _LangTile(
              lang: lang,
              isSelected: lang.code == currentCode,
              onTap: () {
                cubit.changeLanguage(lang.code);
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ── Language Tile ─────────────────────────────────────────────────────────────

class _LangTile extends StatelessWidget {
  final dynamic lang;
  final bool isSelected;
  final VoidCallback onTap;

  const _LangTile({
    required this.lang,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.splashBg : AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.strokeColor,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Text(lang.flag, style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lang.nativeName,
                      style: TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textColor,
                      ),
                    ),
                    Text(
                      lang.name,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 12,
                        color: AppColors.descriptionColor,
                      ),
                    ),
                  ],
                ),
              ),
              if (isSelected)
                const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.primary,
                  size: 22,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
