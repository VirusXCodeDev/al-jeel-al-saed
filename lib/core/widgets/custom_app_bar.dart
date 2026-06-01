import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/dimensions.dart';
import '../../../../core/utils/text_styles.dart';
import 'custom_back_button.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final bool isLoading;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBack = true,
    this.isLoading = false,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      leading: showBack ? const CustomBackButton() : null,
      title: isLoading
          ? const _TitleShimmer()
          : Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: monsterBold(context).copyWith(
                fontSize: Dimensions.fontSize16,
                color: theme.colorScheme.onSurface,
              ),
            ),
      centerTitle: true,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _TitleShimmer extends StatefulWidget {
  const _TitleShimmer();

  @override
  State<_TitleShimmer> createState() => _TitleShimmerState();
}

class _TitleShimmerState extends State<_TitleShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const base = Color(0xFFE8E8E8);
    const highlight = Color(0xFFF5F5F5);

    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, child) {
        return ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: const [base, highlight, base],
            stops: [
              (_ctrl.value - 0.3).clamp(0.0, 1.0),
              _ctrl.value.clamp(0.0, 1.0),
              (_ctrl.value + 0.3).clamp(0.0, 1.0),
            ],
          ).createShader(bounds),
          child: Container(
            width: 120.w,
            height: 14.h,
            decoration: BoxDecoration(
              color: base,
              borderRadius: BorderRadius.circular(7.r),
            ),
          ),
        );
      },
    );
  }
}
