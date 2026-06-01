import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';

/// Auto-scrolling image carousel for product cards.
///
/// If only one image is provided, it shows a static image (no carousel).
/// Multiple images auto-cycle every [autoPlayDuration].
class AutoImageCarousel extends StatefulWidget {
  final List<String> images;
  final Duration autoPlayDuration;
  final BoxFit fit;
  final bool isDark;
  final BorderRadius? borderRadius;
  final bool showDots;

  const AutoImageCarousel({
    super.key,
    required this.images,
    this.autoPlayDuration = const Duration(seconds: 3),
    this.fit = BoxFit.cover,
    this.isDark = false,
    this.borderRadius,
    this.showDots = true,
  });

  @override
  State<AutoImageCarousel> createState() => _AutoImageCarouselState();
}

class _AutoImageCarouselState extends State<AutoImageCarousel> {
  late final PageController _controller;
  Timer? _timer;
  int _currentPage = 0;

  List<String> get _validImages =>
      widget.images.where((url) => url.isNotEmpty).toList();

  @override
  void initState() {
    super.initState();
    _controller = PageController();
    if (_validImages.length > 1) {
      _startAutoPlay();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    _timer = Timer.periodic(widget.autoPlayDuration, (timer) {
      if (!mounted || !_controller.hasClients) return;
      final next = (_currentPage + 1) % _validImages.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_validImages.isEmpty) {
      return const _Placeholder();
    }

    if (_validImages.length == 1) {
      return _buildImage(_validImages.first);
    }

    return Stack(
      children: [
        PageView.builder(
          controller: _controller,
          itemCount: _validImages.length,
          onPageChanged: (i) => setState(() => _currentPage = i),
          itemBuilder: (_, i) => _buildImage(_validImages[i]),
        ),
        if (widget.showDots && _validImages.length > 1)
          Positioned(
            bottom: 4.h,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _validImages.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: EdgeInsets.symmetric(horizontal: 2.w),
                  width: _currentPage == i ? 10.w : 4.w,
                  height: 4.w,
                  decoration: BoxDecoration(
                    color: _currentPage == i
                        ? AppColors.primary
                        : Colors.white.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildImage(String url) {
    return CachedNetworkImage(
      imageUrl: url,
      width: double.infinity,
      fit: widget.fit,
      placeholder: (ctx, url) => Container(
        color: AppColors.primary.withValues(alpha: 0.05),
      ),
      errorWidget: (ctx, url, error) => const _Placeholder(),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary.withValues(alpha: 0.05),
      child: Center(
        child: Icon(
          Icons.image_outlined,
          color: AppColors.primary.withValues(alpha: 0.3),
          size: 40.w,
        ),
      ),
    );
  }
}
