import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';

class AppPaginationLoader extends StatefulWidget {
  const AppPaginationLoader({super.key});

  @override
  State<AppPaginationLoader> createState() => _AppPaginationLoaderState();
}

class _AppPaginationLoaderState extends State<AppPaginationLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  static const _count = 3;
  static const _dotSize = 6.0;
  static const _spacing = 5.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(_count, (i) {
            final start = i * 0.2;
            final end = (start + 0.6).clamp(0.0, 1.0);
            final scale = TweenSequence([
              TweenSequenceItem(
                tween: Tween(begin: 0.5, end: 1.0)
                    .chain(CurveTween(curve: Curves.easeOut)),
                weight: 40,
              ),
              TweenSequenceItem(
                tween: Tween(begin: 1.0, end: 0.5)
                    .chain(CurveTween(curve: Curves.easeIn)),
                weight: 40,
              ),
              TweenSequenceItem(
                tween: ConstantTween(0.5),
                weight: 20,
              ),
            ]).animate(
              CurvedAnimation(
                parent: _controller,
                curve: Interval(start, end),
              ),
            );

            final opacity = Tween(begin: 0.3, end: 1.0).animate(
              CurvedAnimation(
                parent: _controller,
                curve: Interval(start, end, curve: Curves.easeInOut),
              ),
            );

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: (_spacing / 2).w),
              child: AnimatedBuilder(
                animation: _controller,
                builder: (_, child) => Opacity(
                  opacity: opacity.value,
                  child: Transform.scale(
                    scale: scale.value,
                    child: Container(
                      width: _dotSize.w,
                      height: _dotSize.w,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
