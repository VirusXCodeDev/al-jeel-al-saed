import 'package:flutter/material.dart';

class CurrencyWidget extends StatelessWidget {
  final num amount;
  final TextStyle? style;
  final bool showSign;
  final bool isCredit;

  const CurrencyWidget({
    super.key,
    required this.amount,
    this.style,
    this.showSign = false,
    this.isCredit = true,
  });

  static String _formatNumber(num amount) {
    final str = amount.toInt().abs().toString();
    return str.replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
  }

  static String format(num amount, {required String currencyLabel}) {
    return '${_formatNumber(amount)} $currencyLabel';
  }

  @override
  Widget build(BuildContext context) {
    final sign = showSign ? (isCredit ? '+' : '-') : '';
    const label = 'QAR';
    return Text('$sign${_formatNumber(amount)} $label', style: style);
  }
}
