import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/dimensions.dart';

// ── Shimmer base ──────────────────────────────────────────────────────────────

class _Shimmer extends StatefulWidget {
  final Widget child;
  const _Shimmer({required this.child});

  @override
  State<_Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<_Shimmer> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
    _anim = Tween<double>(begin: -1.5, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const base = Color(0xFFEDEDED);
    const highlight = Color(0xFFF5F5F5);

    return AnimatedBuilder(
      animation: _anim,
      builder: (_, child) => ShaderMask(
        blendMode: BlendMode.srcATop,
        shaderCallback: (bounds) => LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: const [base, highlight, base],
          stops: [
            (_anim.value - 0.3).clamp(0.0, 1.0),
            _anim.value.clamp(0.0, 1.0),
            (_anim.value + 0.3).clamp(0.0, 1.0),
          ],
        ).createShader(bounds),
        child: widget.child,
      ),
    );
  }
}

// ── Skeleton box ──────────────────────────────────────────────────────────────

class _SkeletonBox extends StatelessWidget {
  final double width;
  final double height;
  final double? radius;

  const _SkeletonBox({
    required this.width,
    required this.height,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFEDEDED),
        borderRadius: BorderRadius.circular(radius ?? 6.r),
      ),
    );
  }
}

// ── Single product card skeleton ──────────────────────────────────────────────

class _ProductCardSkeleton extends StatelessWidget {
  final bool showConditionBadge;

  const _ProductCardSkeleton({
    this.showConditionBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(Dimensions.radius15.r),
        border: Border.all(color: const Color(0xFFEDEDED)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image area
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                      top: Radius.circular(Dimensions.radius15.r)),
                  child: _SkeletonBox(
                    width: double.infinity,
                    height: double.infinity,
                    radius: 0,
                  ),
                ),
                if (showConditionBadge)
                  Positioned(
                    top: 6.h,
                    right: 6.w,
                    child: _SkeletonBox(width: 40.w, height: 18.h, radius: 6.r),
                  ),
              ],
            ),
          ),

          // Info area
          Expanded(
            flex: 4,
            child: Padding(
              padding: EdgeInsets.all(10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SkeletonBox(width: double.infinity, height: 11.h),
                  SizedBox(height: 5.h),
                  _SkeletonBox(width: 100.w, height: 9.h),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _SkeletonBox(width: 70.w, height: 12.h),
                      _SkeletonBox(width: 28.w, height: 28.w, radius: 100),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Public grid skeleton widget ───────────────────────────────────────────────

class ExploreGridSkeleton extends StatelessWidget {
  final bool showConditionBadge;
  final double childAspectRatio;

  const ExploreGridSkeleton({
    super.key,
    this.showConditionBadge = false,
    this.childAspectRatio = 0.78,
  });

  @override
  Widget build(BuildContext context) {
    return _Shimmer(
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          Dimensions.pageHorizontalPadding.w,
          0,
          Dimensions.pageHorizontalPadding.w,
          100.h,
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12.h,
          crossAxisSpacing: 12.w,
          childAspectRatio: childAspectRatio,
        ),
        itemCount: 6,
        itemBuilder: (_, child) => _ProductCardSkeleton(
          showConditionBadge: showConditionBadge,
        ),
      ),
    );
  }
}
