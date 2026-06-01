import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class JsRefreshIndicator extends StatelessWidget {
  final Widget child;
  final Future<void> Function() onRefresh;

  const JsRefreshIndicator({
    super.key,
    required this.child,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: AppColors.primary,
      backgroundColor: Theme.of(context).cardColor,
      strokeWidth: 2.5,
      child: child,
    );
  }
}
