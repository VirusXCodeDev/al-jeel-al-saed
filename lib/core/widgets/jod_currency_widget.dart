import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../cubits/localization/localization_cubit.dart';

/// Displays an amount in Jordanian Dinar (JOD) formatted for the current locale.
///
/// Formatting per locale:
///   ar  →  د.أ 10.500  (Arabic symbol, 3 decimal places)
///   en  →  JOD 10.500
///   de  →  10,500 JOD  (comma as decimal separator)
///   fr  →  10,500 JOD  (comma as decimal separator)
class JodCurrencyWidget extends StatelessWidget {
  final double amount;
  final TextStyle? style;
  final TextAlign textAlign;

  const JodCurrencyWidget({
    super.key,
    required this.amount,
    this.style,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocalizationCubit, Locale>(
      builder: (context, locale) {
        return Text(
          _format(amount, locale.languageCode),
          style: style,
          textAlign: textAlign,
        );
      },
    );
  }

  static String format(double amount, String languageCode) =>
      _format(amount, languageCode);

  static String _format(double amount, String languageCode) {
    switch (languageCode) {
      case 'ar':
        final fmt = NumberFormat.currency(
          locale: 'ar_JO',
          symbol: 'د.أ ',
        )
          ..minimumFractionDigits = 0
          ..maximumFractionDigits = 3;
        return fmt.format(amount);
      case 'de':
        final fmt = NumberFormat.currency(
          locale: 'de_DE',
          symbol: ' JOD',
        )
          ..minimumFractionDigits = 0
          ..maximumFractionDigits = 3;
        return fmt.format(amount);
      case 'fr':
        final fmt = NumberFormat.currency(
          locale: 'fr_FR',
          symbol: ' JOD',
        )
          ..minimumFractionDigits = 0
          ..maximumFractionDigits = 3;
        return fmt.format(amount);
      case 'en':
      default:
        final fmt = NumberFormat.currency(
          locale: 'en_US',
          symbol: 'JOD ',
        )
          ..minimumFractionDigits = 0
          ..maximumFractionDigits = 3;
        return fmt.format(amount);
    }
  }
}
